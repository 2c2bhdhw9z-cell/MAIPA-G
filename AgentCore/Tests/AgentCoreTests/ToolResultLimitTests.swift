import Foundation
import Testing
@testable import AgentCore

@Suite("Tool result payload limit")
struct ToolResultLimitTests {
    static let limit = Transcript.maxToolResultCharacters

    @Test func capIncludesMarkerAndPreservesSmallResults() {
        #expect(Self.limit == 30_000)
        for count in [0, 29_999, 30_000, 30_001, 300_000] {
            let text = String(repeating: "x", count: count)
            let capped = Transcript.cappedToolResult(text)
            #expect(capped.count <= min(count, Self.limit) && capped.count >= min(count, Self.limit) - 1)
            if count <= Self.limit {
                #expect(capped == text)
            } else {
                // The start and the end are kept, with the cut in the middle.
                #expect(capped.hasPrefix("xxxx") && capped.hasSuffix("xxxx"))
                #expect(capped.contains("characters cut from the middle"))
            }
            #expect(Transcript.cappedToolResult(capped) == capped)
        }
    }

    @Test func capPreservesUnicodeCharacters() throws {
        let character = "👩🏽‍💻"
        let text = String(repeating: character, count: Self.limit + 1)
        let capped = Transcript.cappedToolResult(text)
        #expect(capped.count <= Self.limit && capped.count >= Self.limit - 1)
        let marker = try #require(capped.range(of: "\n\n[... "))
        let end = try #require(capped.range(of: " ...]\n\n"))
        #expect(capped[..<marker.lowerBound].allSatisfy { String($0) == character })
        #expect(capped[end.upperBound...].allSatisfy { String($0) == character })
    }

    @Test func replayCapsResultsIncludingJSONEscaping() throws {
        // Quotes, backslashes and control characters expand when encoded in the envelope.
        for unit in ["x", "\"\\\n\t\u{0000}", "👩🏽‍💻"] {
            let text = String(repeating: unit, count: 80_001)
            var call = ToolCallRecord(id: "large", name: "read_file", arguments: "{}", summary: "Read file")
            call.result = text
            let output = Transcript.toolResultText(for: call)
            #expect(output.count <= Self.limit)
            let jsonStart = try #require(output.firstIndex(of: "{"))
            let envelope = try #require(JSONValue.parse(String(output[jsonStart...])))
            #expect(envelope["kind"]?.stringValue == "untrusted_tool_data")
            #expect(envelope["tool"]?.stringValue == "read_file")
            #expect(envelope["content"]?.stringValue?.hasPrefix(unit) == true)
            #expect(call.result == text)
        }
    }

    @Test func oversizedToolNameCannotBypassCap() throws {
        var call = ToolCallRecord(id: "unknown", name: String(repeating: "x", count: 30_000), arguments: "{}", summary: "Unknown tool")
        call.result = "Unknown tool"
        let output = Transcript.toolResultText(for: call)
        #expect(output.count <= Self.limit)
        let jsonStart = try #require(output.firstIndex(of: "{"))
        #expect(JSONValue.parse(String(output[jsonStart...])) != nil)
    }

    @Test func replayKeepsSmallResultAndInterruptedCall() throws {
        var call = ToolCallRecord(id: "small", name: "read_file", arguments: "{}", summary: "Read file")
        #expect(Transcript.toolResultText(for: call) == Transcript.interruptedToolResult)
        call.result = "short \"quoted\" output\n"
        let output = Transcript.toolResultText(for: call)
        let jsonStart = try #require(output.firstIndex(of: "{"))
        let envelope = try #require(JSONValue.parse(String(output[jsonStart...])))
        #expect(envelope["content"]?.stringValue == call.result)
    }

    @Test func savedHistoryAndCurrentTurnAreCappedWithIDsIntact() throws {
        var call = ToolCallRecord(id: "history", name: "read_file", arguments: "{}", summary: "Read file")
        call.result = String(repeating: "old", count: 40_000)
        var step = AssistantStep()
        step.toolCalls = [call]
        var turn = AssistantTurn()
        turn.steps = [step]
        var chat = Chat()
        chat.messages = [.user("Read"), ChatMessage(body: .assistant(turn)), .user("Continue")]
        call.id = "current"
        step.toolCalls = [call]
        turn.steps = [step]
        chat.messages.append(ChatMessage(body: .assistant(turn)))
        let messages = Transcript.messages(for: chat, systemPrompt: "system")
        let results = messages.filter { $0.role == .tool }
        #expect(results.count == 2)
        #expect(results.map(\.toolCallID) == ["history", "current"])
        #expect(results.allSatisfy { ($0.content?.count ?? 0) <= Self.limit })
    }

    @Test func liveSuccessAndErrorsAreCappedBeforeNextRequest() async throws {
        for throwsError in [false, true] {
            let transport = ScriptedTransport([
                .events([
                    AgentLoopTests.toolCall(id: "large", name: "large_result", arguments: "{}"),
                    AgentLoopTests.toolsDone,
                ]),
                .events([AgentLoopTests.text("Done"), AgentLoopTests.done]),
            ])
            let text = String(repeating: "\"\\\n", count: 80_000)
            let (turn, _) = await AgentLoopTests.runToEnd(
                transport,
                chat: AgentLoopTests.newChat("Read the output"),
                route: AgentLoopTests.route(),
                tools: [LargeResultTool(text: text, throwsError: throwsError)]
            )
            let finished = try #require(turn)
            #expect(finished.status == .done)
            let call = try #require(finished.steps.first?.toolCalls.first)
            // Cut so that it fits whole in its envelope, JSON escaping included, before the next request.
            let stored = try #require(call.result)
            #expect(stored.count <= Self.limit)
            #expect(Transcript.wrapToolResult(stored, tool: "large_result").count <= Self.limit)
            #expect(call.status == (throwsError ? .failed : .done))
            #expect(call.detail == text)
            #expect(transport.requestCount == 2)
            let sent = try #require(transport.sentBodies.last?["messages"]?.arrayValue)
            let result = try #require(sent.first { $0["role"]?.stringValue == "tool" })
            #expect(result["tool_call_id"]?.stringValue == "large")
            let content = try #require(result["content"]?.stringValue)
            #expect(content.count <= Self.limit)
            #expect(content.contains("characters cut from the middle"))
        }
    }
}

private struct LargeResultTool: AgentTool {
    let text: String
    let throwsError: Bool
    let name = "large_result"
    var spec: ToolSpec {
        ToolSpec(name: name, description: "Test large output", parameters: ["type": "object"])
    }
    func runningSummary(for arguments: JSONValue) -> String { "Reading output…" }
    func run(arguments: JSONValue, progress: @escaping @Sendable (String) -> Void) async throws -> ToolOutput {
        if throwsError { throw ToolInputError(text) }
        return ToolOutput(forModel: text, summary: "Read output", detail: text)
    }
}

@Suite("Earlier tool output stays whole")
struct OlderToolOutputTests {
    /// Owner, 21 December 2026: "I always end up having less". Earlier replies' output used to be
    /// cut at every new message (6,000 then 1,500 characters a result), so the context fell from
    /// 35% to 21% between two replies. Like Kiro, only compaction makes the history shorter now.
    @Test("An earlier reply's tool results and arguments go to the AI as they were, however old")
    func earlierRepliesGoWhole() throws {
        let result = String(repeating: "a", count: 18_000)
        let written = JSONValue.object(["path": "Sources/App.swift", "content": .string(String(repeating: "let value = 1\n", count: 600))]).jsonString()
        var chat = Chat()
        for index in 0..<6 {
            var read = ToolCallRecord(id: "read-\(index)", name: "mcp_github_api_request", arguments: written, summary: "GitHub")
            read.result = result
            var step = AssistantStep()
            step.toolCalls = [read]
            var turn = AssistantTurn(status: .done)
            turn.steps = [step]
            chat.messages.append(.user("ask \(index)"))
            chat.messages.append(ChatMessage(body: .assistant(turn)))
        }
        chat.messages.append(.user("and now?"))
        chat.messages.append(ChatMessage(body: .assistant(AssistantTurn())))
        let messages = Transcript.messages(for: chat, systemPrompt: "system")
        let results = messages.filter { $0.role == .tool }.compactMap(\.content)
        #expect(results.count == 6)
        #expect(results.allSatisfy { $0.contains(result) })
        let arguments = messages.compactMap(\.toolCalls).flatMap { $0 }.map(\.function.arguments)
        #expect(arguments.count == 6 && arguments.allSatisfy { $0 == written })
    }
}
