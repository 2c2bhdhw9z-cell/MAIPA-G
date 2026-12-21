import Foundation
import Testing
@testable import AgentCore

/// The owner's screenshots of 21 December 2026 (Signer chat bd0fc0a8, snes-tas-studio): "one photo
/// is too much for the vm" (every reply from his 11:23 AM screenshot on ran on the phone), the
/// computer couldn't deploy to Cloudflare ("Authentication required"), GitHub workflow starts failed
/// ten times with "ref wasn't supplied", and replies spent whole AI calls on the chat's status.
@Suite("Screenshots stay on the computer, connector sign-ins renew there, and API bodies get through")
struct ScreenshotChatFixesTests {
    #if os(Linux)
    static let onLinux = true
    #else
    static let onLinux = false
    #endif

    static func picture(_ name: String, bytes: Int) -> AttachmentReference {
        let id = UUID()
        return AttachmentReference(id: id, name: name, mimeType: "image/jpeg", kind: .image, path: "attachments/\(id.uuidString.lowercased())/\(name)", bytes: bytes)
    }

    /// His chat as it was at 1:57 PM: 17 screenshots of about 180 KB over earlier messages, then
    /// a message with none.
    static func chatOfScreenshots(count: Int = 17, bytes: Int = 180_000, newest: [AttachmentReference] = []) -> (Chat, [UUID: Data], [AttachmentReference]) {
        var chat = Chat()
        var data: [UUID: Data] = [:]
        var all: [AttachmentReference] = []
        for index in 0..<count {
            let picture = Self.picture("Photo \(index).jpg", bytes: bytes)
            chat.messages.append(.user("Where.", attachments: [picture]))
            chat.messages.append(ChatMessage(body: .assistant(AssistantTurn(status: .done))))
            data[picture.id] = Data(repeating: UInt8(index % 255), count: bytes)
            all.append(picture)
        }
        chat.messages.append(.user("I shouldn't have to do that.", attachments: newest))
        for picture in newest {
            data[picture.id] = Data(repeating: 7, count: picture.bytes)
            all.append(picture)
        }
        chat.messages.append(ChatMessage(body: .assistant(AssistantTurn())))
        return (chat, data, all)
    }

    @Test("A chat full of screenshots no longer sends the reply to the phone: files on the computer stay out of the request")
    func screenshotsOnTheComputerStayOutOfTheRequest() throws {
        let (chat, data, all) = Self.chatOfScreenshots()
        #expect(data.values.reduce(0) { $0 + $1.count } > VMTurnRequest.inlineAttachmentBudget, "what sent every reply to the phone")
        let inline = try #require(VMTurnRequest.inlineAttachments(data, chat: chat, onComputer: Set(all.map(\.id))))
        #expect(inline.isEmpty)
    }

    @Test("Pictures that didn't reach the computer go newest first within the limit, the newest message's always")
    func picturesNotOnTheComputerGoNewestFirst() throws {
        let newest = Self.picture("Photo.jpg", bytes: 150_000)
        let (chat, data, all) = Self.chatOfScreenshots(newest: [newest])
        let inline = try #require(VMTurnRequest.inlineAttachments(data, chat: chat, onComputer: []))
        #expect(inline[newest.id] != nil)
        #expect(inline.values.reduce(0) { $0 + $1.count } <= VMTurnRequest.inlineAttachmentBudget)
        // The oldest are the ones left out.
        let older = all.dropLast()
        #expect(inline[older.last!.id] != nil)
        #expect(inline[older.first!.id] == nil)
        // A picture made smaller for sending isn't the computer's file, so it still goes.
        var shrunk = data
        shrunk[older.first!.id] = Data(count: 1_000)
        let withShrunk = try #require(VMTurnRequest.inlineAttachments(shrunk, chat: chat, onComputer: Set(all.map(\.id))))
        #expect(withShrunk.keys.sorted() == [older.first!.id])
    }

    @Test("Only the newest message's own pictures, too big and not on the computer, keep the reply on the phone")
    func onlyTheNewestMessageCanKeepTheReplyOnThePhone() {
        let big = [Self.picture("A.png", bytes: 2_000_000), Self.picture("B.png", bytes: 2_000_000)]
        let (chat, data, _) = Self.chatOfScreenshots(count: 2, newest: big)
        #expect(VMTurnRequest.inlineAttachments(data, chat: chat, onComputer: []) == nil)
        #expect(VMTurnRequest.inlineAttachments(data, chat: chat, onComputer: Set(big.map(\.id))) != nil)
    }

    @Test("The runner reads the chat's pictures from its own copies, so the AI still sees every one")
    func runnerReadsPicturesFromItsCopies() throws {
        let home = FileManager.default.temporaryDirectory.appendingPathComponent("maipag-pictures-\(UUID().uuidString)", isDirectory: true)
        defer { try? FileManager.default.removeItem(at: home) }
        let (chat, data, all) = Self.chatOfScreenshots(count: 3, bytes: 2_000)
        for picture in all {
            let file = home.appendingPathComponent(ComputerControl.attachmentHomePath(picture))
            try FileManager.default.createDirectory(at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
            try data[picture.id]!.write(to: file)
        }
        // One copy on the computer that isn't the same size isn't used.
        try Data(count: 5).write(to: home.appendingPathComponent(ComputerControl.attachmentHomePath(all[1])))
        let route = Route(model: "test/model", plugins: [], effort: .medium, automaticCaching: false, isFree: false, isAuto: false, label: "test", contextWindow: 200_000, contextBudget: 199_000)
        let request = VMTurnRequest(
            id: VMRun.newTurnID(), chat: chat, route: route, systemPrompt: "be kind", allowTools: true, spendLimit: nil,
            fallbackModels: [], resumeNote: nil, lastUserMessage: "I shouldn't have to do that.", webEnabled: false, repo: nil,
            attachmentData: [:]
        )
        let loaded = VMTurnRunner.chatAttachmentData(request: request, home: home)
        #expect(loaded[all[0].id] == data[all[0].id])
        #expect(loaded[all[1].id] == nil)
        #expect(loaded[all[2].id] == data[all[2].id])
        let messages = Transcript.messages(for: chat, systemPrompt: "x", attachmentData: loaded)
        let pictures = messages.flatMap { $0.contentParts ?? [] }.filter { $0["type"]?.stringValue == "image_url" }
        #expect(pictures.count == 2)
    }

    static func connector(_ name: String) -> ConnectorConfiguration {
        ConnectorConfiguration(serverID: "mcp:\(name.lowercased())", displayName: name, kind: .remote, endpoint: URL(string: "https://mcp.\(name.lowercased()).com/mcp"))
    }

    static func handOver(_ tokens: [(ConnectorConfiguration, String)], to file: URL) throws {
        let connectors = tokens.map { VMConnector(configuration: $0.0, tools: [], accessToken: $0.1) }
        try VMCoding.pack(VMSecrets(openRouterKey: nil, githubToken: nil, connectors: connectors)).write(to: file)
    }

    @Test("A connector refused on the computer takes the phone's next sign-in, and one wait that runs out isn't repeated")
    func computerWaitsForTheNextSignIn() async throws {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent("maipag-signins-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: folder) }
        let file = folder.appendingPathComponent(VMRun.connectorSignInsFile)
        let cloudflare = Self.connector("Cloudflare"), linear = Self.connector("Linear")
        let signIns = HandedOverSignIns(file: file, waitForFresh: 30, pollSeconds: 0.05)
        let old = ConnectorCredential(accessToken: "cf-old", clientID: "maipa-g-computer")

        // Already handed over: taken at once, and the file is gone; Linear's is kept for later.
        try Self.handOver([(cloudflare, "cf-new"), (linear, "ln-new")], to: file)
        let renewed = try await signIns.newer(than: old, for: cloudflare)
        #expect(renewed.accessToken == "cf-new" && renewed.clientID == "maipa-g-computer")
        #expect(!FileManager.default.fileExists(atPath: file.path))
        #expect(try await signIns.newer(than: ConnectorCredential(accessToken: "ln-old", clientID: "c"), for: linear).accessToken == "ln-new")

        // Arriving while it waits (written from another thread, as the phone's command would).
        DispatchQueue.global().asyncAfter(deadline: .now() + 0.15) {
            try? Self.handOver([(cloudflare, "cf-newer")], to: file)
        }
        #expect(try await signIns.newer(than: renewed, for: cloudflare).accessToken == "cf-newer")

        // Nothing comes: it says what to do, and the next refusal doesn't wait again.
        let alone = HandedOverSignIns(file: file, waitForFresh: 0.4, pollSeconds: 0.05)
        let current = ConnectorCredential(accessToken: "cf-newer", clientID: "maipa-g-computer")
        let firstStarted = Date()
        await #expect(throws: ToolInputError.self) { try await alone.newer(than: current, for: cloudflare) }
        #expect(Date().timeIntervalSince(firstStarted) >= 0.4)
        #expect(await alone.waitsAgain(for: cloudflare) == false)
        do {
            _ = try await alone.newer(than: current, for: cloudflare)
            Issue.record("expected a refusal")
        } catch {
            #expect(String(describing: error).contains("open MAIPA-G"))
        }
        // Until a new one arrives.
        try Self.handOver([(cloudflare, "cf-latest")], to: file)
        #expect(try await alone.newer(than: current, for: cloudflare).accessToken == "cf-latest")
        #expect(await alone.waitsAgain(for: cloudflare))
    }

    @Test("The phone hands renewed sign-ins to a running reply without tools or refresh tokens", .enabled(if: onLinux))
    func phoneHandsOverSignIns() async throws {
        let home = FileManager.default.temporaryDirectory.appendingPathComponent("maipag-handover-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: home, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: home) }
        let vm = VMControl(computer: ComputerControl.local(machine: "test", home: home))
        let id = VMRun.newTurnID()
        let cloudflare = Self.connector("Cloudflare")
        let tool = ConnectorToolDefinition(serverID: cloudflare.serverID, serverName: "Cloudflare", originalName: "execute", description: "Run code", inputSchema: ["type": "object"])
        try await vm.handOverConnectorSignIns(id: id, connectors: [VMConnector(configuration: cloudflare, tools: [tool], accessToken: "cf-fresh", headers: ["X-Key": "secret"])])
        let file = home.appendingPathComponent(VMRun.folder(id)).appendingPathComponent(VMRun.connectorSignInsFile)
        let handed = try VMCoding.unpack(VMSecrets.self, from: Data(contentsOf: file))
        #expect(handed.connectors.count == 1 && handed.connectors[0].tools.isEmpty && handed.connectors[0].headers.isEmpty)
        #expect(handed.githubToken == nil && handed.openRouterKey == nil)
        let signIns = HandedOverSignIns(file: file, waitForFresh: 1, pollSeconds: 0.05)
        #expect(try await signIns.newer(than: ConnectorCredential(accessToken: "cf-dead", clientID: "c"), for: cloudflare).accessToken == "cf-fresh")
        // A new run in the same folder starts without an old hand-over.
        #expect(VMControl.staleRunCleanup.contains("\"$d/\(VMRun.connectorSignInsFile)\""))
    }

    @Test("GitHub's API takes the body as JSON text, for AIs that can only send an empty body object")
    func apiRequestTakesTheBodyAsText() async throws {
        final class Recorder: HTTPTransport, @unchecked Sendable {
            let lock = NSLock()
            var requests: [HTTPRequest] = []
            func send(_ request: HTTPRequest) async throws -> HTTPResponse {
                lock.withLock { requests.append(request) }
                return HTTPResponse(status: 204, headers: [:], body: Data())
            }
            func stream(_ request: HTTPRequest) async throws -> HTTPStreamResponse { HTTPStreamResponse(status: 500, headers: [:], body: AsyncThrowingStream { $0.finish() }) }
        }
        let recorder = Recorder()
        let configuration = ConnectorConfiguration(
            serverID: "builtin:github", displayName: "GitHub", kind: .builtin, endpoint: URL(string: "https://api.github.com"),
            launchValues: ["provider": "github", "base_url": "https://api.github.com", "auth_style": "bearer"], secretNames: ["api_key"]
        )
        let tools = VMTurnRunner.gitHubAPITools(configuration, transport: recorder, token: { "ghs_token" })
        let request = try #require(tools.first { $0.name == "mcp_github_api_request" })
        #expect(request.spec.function.parameters["properties"]?["body_json"]?["type"]?.stringValue == "string")
        let dispatch = "/repos/2c2bhdhw9z-cell/snes-tas-studio/actions/workflows/build.yml/dispatches"

        // What his AI sent ten times, now with the body as text beside it.
        _ = try await request.runApproved(arguments: ["method": "POST", "path": .string(dispatch), "body": [:], "body_json": #"{"ref":"maipa-g/redesign"}"#]) { _ in }
        var sent = try #require(recorder.requests.last)
        #expect(sent.body.flatMap(JSONValue.parse)?["ref"]?.stringValue == "maipa-g/redesign")
        #expect(sent.headers["Content-Type"] == "application/json")

        // JSON text put in `body` itself is sent as that JSON, not as a quoted string.
        _ = try await request.runApproved(arguments: ["method": "POST", "path": .string(dispatch), "body": #"{"ref":"main"}"#]) { _ in }
        sent = try #require(recorder.requests.last)
        #expect(sent.body.flatMap(JSONValue.parse)?["ref"]?.stringValue == "main")

        // A body object works as before, and no body sends none.
        _ = try await request.runApproved(arguments: ["method": "POST", "path": .string(dispatch), "body": ["ref": "main"]]) { _ in }
        #expect(try #require(recorder.requests.last).body.flatMap(JSONValue.parse)?["ref"]?.stringValue == "main")
        _ = try await request.runApproved(arguments: ["path": "/user"]) { _ in }
        #expect(try #require(recorder.requests.last).body == nil)

        await #expect(throws: ToolInputError.self) {
            _ = try await request.runApproved(arguments: ["method": "POST", "path": .string(dispatch), "body_json": "{ref: main"]) { _ in }
        }
    }

    /// "I get the chat to like 50%… come back… it's at like 26%": his 9:39 AM reply ended at 35.0%
    /// and the next one started at 21.5%, because the last reply's tool output was cut once a new
    /// message came. The Context circle shows the newest request's size.
    @Test("Starting the next reply doesn't make the context smaller: the last reply's output still goes whole")
    func contextDoesNotDropAtTheNextMessage() {
        var call = ToolCallRecord(id: "read", name: "read_file", arguments: #"{"path":"TelegramSigner/Public/index.html"}"#, summary: "Read")
        call.result = String(repeating: "<div class=\"signer\">limit 500 MiB</div>\n", count: 600)
        var step = AssistantStep()
        step.toolCalls = [call]
        var chat = Chat()
        chat.messages = [.user("Upgrade it to 500"), ChatMessage(body: .assistant(AssistantTurn(status: .running, steps: [step])))]
        func size() -> Int { Transcript.messages(for: chat, systemPrompt: "system").reduce(0) { $0 + Transcript.messageTokens($1) } }
        let duringReply = size()
        chat.messages[1].assistantTurn?.status = .done
        chat.messages += [.user("Which."), ChatMessage(body: .assistant(AssistantTurn()))]
        #expect(size() >= duringReply)
        // Still the same after a few more messages.
        for ask in ["Where.", "There.", "Done."] {
            chat.messages += [.user(ask), ChatMessage(body: .assistant(AssistantTurn(status: .done)))]
        }
        #expect(size() >= duringReply)
    }

    @Test("The chat's status never costs a step of its own")
    func sessionStatusRidesAlong() {
        #expect(SystemPrompt.make(userLogin: nil, repo: nil).contains("never spend a step on it alone"))
        #expect(UpdateSessionInformationTool().spec.function.description.contains("never in a step of its own"))
    }
}
