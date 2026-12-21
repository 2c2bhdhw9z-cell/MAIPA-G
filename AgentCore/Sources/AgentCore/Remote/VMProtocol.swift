import Foundation

// Owner's rule, 11 November 2026: all agent work runs on his own Linux computer (the chat computer,
// a Fly.io Sprite), not on the phone and not on GitHub. GitHub only builds the app. The phone hands
// a reply's turn to MAIPAGRunner on that computer, which keeps going when the app is closed, writes
// its state after every step, and is picked up again when the app comes back.
//
// Everything lives under ~/.maipa-g/runs/<id>/ on the computer:
//   request.json   what to run (the chat, the prompt, the route, the repo, the staged files)
//   secrets.json   keys, mode 0600, read and deleted by the runner before any command runs
//   state/<n>.json.gz  the runner's state after step n; `seq` names the newest
//   steer/<n>.txt  messages typed while the reply runs
//   stop           Stop was tapped
//   runner.pid     the runner's process (its own process group)
//   runner.log     progress lines, never a key

/// The layout and names shared by the phone and the runner.
public enum VMRun {
    public static let root = ".maipa-g/runs"
    public static let runnerRoot = ".maipa-g/runner"

    public static func isRunID(_ id: String) -> Bool {
        !id.isEmpty && id.count <= 64 && id.allSatisfy { ($0.isASCII && ($0.isLetter || $0.isNumber)) || $0 == "-" }
    }

    /// The run's folder relative to the computer's home folder.
    public static func folder(_ id: String) -> String { "\(root)/\(id)" }
    /// Where the phone puts the next MAIPA-G-data token (read and deleted by the runner).
    public static let dataTokenRefreshFile = "data-token-refresh.json.gz"
    /// Where the phone puts renewed connector sign-ins (read and deleted by the runner).
    public static let connectorSignInsFile = "connector-refresh.json.gz"

    public static func newTurnID() -> String { "turn-" + UUID().uuidString.lowercased() }
    public static func jobRunID(_ job: UUID) -> String { "job-" + job.uuidString.lowercased() }
}

/// `Route` as it travels to the runner.
public struct VMRoute: Codable, Sendable, Hashable {
    public var model: String
    public var plugins: [JSONValue]
    public var effort: ThinkingLevel?
    public var automaticCaching: Bool
    public var isFree: Bool
    public var isAuto: Bool
    public var label: String
    public var contextWindow: Int
    public var contextBudget: Int
    public var maxOutputTokens: Int?
    public var readsImages: Bool
    public var readsPDFs: Bool
    public var generatesImages: Bool
    public var priceStepTokens: Int?

    public init(_ route: Route) {
        model = route.model; plugins = route.plugins; effort = route.effort
        automaticCaching = route.automaticCaching; isFree = route.isFree; isAuto = route.isAuto
        label = route.label; contextWindow = route.contextWindow; contextBudget = route.contextBudget
        maxOutputTokens = route.maxOutputTokens; readsImages = route.readsImages
        readsPDFs = route.readsPDFs; generatesImages = route.generatesImages
        priceStepTokens = route.priceStepTokens
    }

    public var route: Route {
        Route(model: model, plugins: plugins, effort: effort, automaticCaching: automaticCaching,
              isFree: isFree, isAuto: isAuto, label: label, contextWindow: contextWindow,
              contextBudget: contextBudget, maxOutputTokens: maxOutputTokens, readsImages: readsImages,
              readsPDFs: readsPDFs, generatesImages: generatesImages, priceStepTokens: priceStepTokens)
    }
}

/// The chat's repo as the runner opens it.
public struct VMTurnRepo: Codable, Sendable, Hashable {
    public var repo: ChatRepo
    /// The branch the reply works on (a still-open pull request's branch, otherwise the chat's).
    public var workingBranch: String
    public var commit: String
    public var directSaveSetting: Bool
    /// The phone's staged files, so the runner starts from exactly what the phone had.
    public var staged: [CheckpointFile]
    /// Saves already made in this chat, so a still-open pull request is continued.
    public var receipts: [SaveReceipt]

    public init(repo: ChatRepo, workingBranch: String, commit: String, directSaveSetting: Bool, staged: [CheckpointFile], receipts: [SaveReceipt]) {
        self.repo = repo; self.workingBranch = workingBranch; self.commit = commit
        self.directSaveSetting = directSaveSetting; self.staged = staged; self.receipts = receipts
    }
}

/// One reply for the runner to carry out.
public struct VMTurnRequest: Codable, Sendable, Hashable {
    public static let currentFormat = 1
    public var format: Int
    public var id: String
    public var chat: Chat
    public var route: VMRoute
    public var systemPrompt: String
    public var allowTools: Bool
    public var spendLimit: Double?
    public var fallbackModels: [String]
    public var resumeNote: String?
    public var lastUserMessage: String
    public var webEnabled: Bool
    public var repo: VMTurnRepo?
    /// Kiro Spec mode: the file tools follow the spec's approval gates.
    public var specMode: Bool
    public var specGate: KiroSpecState?
    public var specKind: KiroSpecKind?
    /// Supervised: nothing is saved until the person reviewed it on the phone.
    public var supervised: Bool
    public var acceptedChanges: [String]
    /// Steering typed before the runner started.
    public var earlySteering: [String]
    /// The chat's pictures and PDFs that aren't on the computer already, keyed by attachment id
    /// (`inlineAttachments`). The runner reads the rest from its own copies in `~/attachments/`.
    public var attachmentData: [UUID: Data]
    /// The person's saved memories, so the AI on the computer can add and edit them like it does
    /// on the phone. What it saves comes back in `VMTurnState.memories`.
    public var memories: [MemoryRecord]?
    /// MAIPA-G-data, where big files the reply makes go (`VMSecrets.dataToken` reaches only it),
    /// and where the chat is kept saved while the phone isn't following.
    public var dataRepository: RepoRef?
    public var dataBranch: String?
    public var createdAt: Date

    public init(
        id: String, chat: Chat, route: Route, systemPrompt: String, allowTools: Bool, spendLimit: Double?,
        fallbackModels: [String], resumeNote: String?, lastUserMessage: String, webEnabled: Bool,
        repo: VMTurnRepo?, specMode: Bool = false, specGate: KiroSpecState? = nil, specKind: KiroSpecKind? = nil,
        supervised: Bool = false, acceptedChanges: [String] = [], earlySteering: [String] = [], attachmentData: [UUID: Data] = [:],
        memories: [MemoryRecord]? = nil, dataRepository: RepoRef? = nil, dataBranch: String? = nil, createdAt: Date = Date()
    ) {
        format = Self.currentFormat
        self.id = id; self.chat = chat; self.route = VMRoute(route); self.systemPrompt = systemPrompt
        self.allowTools = allowTools; self.spendLimit = spendLimit; self.fallbackModels = fallbackModels
        self.resumeNote = resumeNote; self.lastUserMessage = lastUserMessage; self.webEnabled = webEnabled
        self.repo = repo; self.specMode = specMode; self.specGate = specGate; self.specKind = specKind; self.supervised = supervised
        self.acceptedChanges = acceptedChanges; self.earlySteering = earlySteering; self.attachmentData = attachmentData
        self.memories = memories; self.dataRepository = dataRepository; self.dataBranch = dataBranch; self.createdAt = createdAt
    }

    /// The most picture and PDF bytes a request carries itself: it goes onto the computer through
    /// the computer's command tool, unlike the chat's files, which the computer downloads.
    public static let inlineAttachmentBudget = 3_000_000
    /// The biggest picture or PDF the AI is sent at all (the phone's limit too).
    public static let largestSentAttachmentBytes = 32 * 1_048_576

    /// The pictures and PDFs that go inside the request. One the computer already has byte for
    /// byte (`onComputer`, where the runner reads it) stays out. The rest go newest first within
    /// `budget`; older ones past it are left out (the AI sees them named as earlier attachments).
    /// The newest message's always go, and nil means even they don't fit.
    ///
    /// Every picture in the chat used to count against the 3 MB, so in a chat of screenshots
    /// (about 180 KB each) every reply from the 17th on ran on the phone, even one with no
    /// picture, and paused whenever the app was left (owner, 21 December 2026: "one photo is
    /// too much for the vm").
    public static func inlineAttachments(_ data: [UUID: Data], chat: Chat, onComputer: Set<UUID>, budget: Int = inlineAttachmentBudget) -> [UUID: Data]? {
        var byID: [UUID: AttachmentReference] = [:]
        var order: [UUID] = []
        var newest: Set<UUID> = []
        for message in chat.messages {
            guard case .user(let user) = message.body else { continue }
            newest = Set(user.attachments.map(\.id))
            for attachment in user.attachments where byID[attachment.id] == nil {
                byID[attachment.id] = attachment
                order.append(attachment.id)
            }
        }
        func needed(_ id: UUID) -> Bool {
            guard let bytes = data[id] else { return false }
            // A copy made smaller for sending isn't the computer's file, so it still goes.
            return !(onComputer.contains(id) && bytes.count == byID[id]?.bytes)
        }
        var chosen: [UUID: Data] = [:]
        var used = 0
        for id in order where newest.contains(id) && needed(id) {
            chosen[id] = data[id]
            used += data[id]?.count ?? 0
        }
        if used > budget { return nil }
        for id in order.reversed() where !newest.contains(id) && needed(id) {
            let size = data[id]?.count ?? 0
            guard used + size <= budget else { continue }
            chosen[id] = data[id]
            used += size
        }
        return chosen
    }
}

/// A remote (HTTP) connector the runner may use: its address, the tools the phone found, and an
/// access token. Never a refresh token: renewing one on the computer would leave the phone with a
/// used-up refresh token.
public struct VMConnector: Codable, Sendable, Hashable {
    public var configuration: ConnectorConfiguration
    public var tools: [ConnectorToolDefinition]
    public var accessToken: String?
    public var headers: [String: String]

    public init(configuration: ConnectorConfiguration, tools: [ConnectorToolDefinition], accessToken: String?, headers: [String: String] = [:]) {
        self.configuration = configuration; self.tools = tools; self.accessToken = accessToken; self.headers = headers
    }
}

/// MAIPA-G's own GitHub App (made for this person's account when they connected GitHub), so a run
/// can renew its GitHub tokens itself. The runner keeps it in memory only.
public struct VMGitHubApp: Codable, Sendable, Hashable {
    public var clientID: String
    public var installationID: Int
    public var privateKeyPEM: String

    public init(clientID: String, installationID: Int, privateKeyPEM: String) {
        self.clientID = clientID
        self.installationID = installationID
        self.privateKeyPEM = privateKeyPEM
    }
}

/// Keys for one run. Written to a 0600 file and deleted by the runner as soon as it reads them.
public struct VMSecrets: Codable, Sendable, Hashable {
    public var openRouterKey: String?
    public var providers: [AIProviderEndpoint]
    public var githubToken: String?
    /// A second token, for the private data repo only (MAIPA-G-data): jobs save there, and a
    /// chat reply puts its big files and the chat itself there.
    public var dataToken: String?
    public var connectors: [VMConnector]
    /// Values for stdio connectors, as Autonomous jobs had them (`<id>.<name>`).
    public var connectorSecrets: [String: String]
    /// For renewing the GitHub tokens above while the run goes on.
    public var githubApp: VMGitHubApp?

    public init(openRouterKey: String?, providers: [AIProviderEndpoint] = [], githubToken: String?, dataToken: String? = nil, connectors: [VMConnector] = [], connectorSecrets: [String: String] = [:], githubApp: VMGitHubApp? = nil) {
        self.openRouterKey = openRouterKey; self.providers = providers; self.githubToken = githubToken
        self.dataToken = dataToken; self.connectors = connectors; self.connectorSecrets = connectorSecrets
        self.githubApp = githubApp
    }

    /// Every value that must never appear in a log, a state file or the chat.
    public var allValues: [String] {
        var values = [openRouterKey, githubToken, dataToken].compactMap { $0 }
        values += providers.map(\.apiKey)
        values += connectors.compactMap(\.accessToken)
        values += connectors.flatMap { $0.headers.values }
        values += connectorSecrets.values
        if let pem = githubApp?.privateKeyPEM {
            values.append(pem)
            values += pem.split(whereSeparator: \.isNewline).map(String.init).filter { !$0.hasPrefix("-----") }
        }
        return values.filter { $0.count >= 8 }
    }
}

/// What the runner reports after each step.
public struct VMTurnState: Codable, Sendable, Hashable {
    public enum Phase: String, Codable, Sendable { case starting, running, finished }
    public var id: String
    public var seq: Int
    public var phase: Phase
    public var turn: AssistantTurn
    /// The repo's staged files, in the final state. While the reply runs they are written to
    /// `staged/<stagedVersion>.json.gz` only when they change, and the phone reads them from there.
    public var staged: [CheckpointFile]?
    public var stagedVersion: Int
    /// Saves the runner made during this reply.
    public var receipts: [SaveReceipt]
    /// How many steer files the runner has taken so far.
    public var steersTaken: Int
    /// Steering that arrived too late for the AI to see; the phone sends it as the next message.
    public var unconsumedSteering: [String]
    /// Memories the AI added or changed during this reply, for the phone to save.
    public var memories: [MemoryRecord]?
    public var error: String?
    public var updatedAt: Date

    public init(id: String, seq: Int, phase: Phase, turn: AssistantTurn, staged: [CheckpointFile]? = nil, stagedVersion: Int = 0, receipts: [SaveReceipt] = [], steersTaken: Int = 0, unconsumedSteering: [String] = [], memories: [MemoryRecord]? = nil, error: String? = nil, updatedAt: Date = Date()) {
        self.id = id; self.seq = seq; self.phase = phase; self.turn = turn; self.staged = staged; self.stagedVersion = stagedVersion
        self.receipts = receipts; self.steersTaken = steersTaken; self.unconsumedSteering = unconsumedSteering
        self.memories = memories; self.error = error; self.updatedAt = updatedAt
    }

    public var isFinished: Bool { phase == .finished }
}

/// Request and state files are gzip'd JSON, base64'd when they cross the command tool.
public enum VMCoding {
    public static func pack<T: Encodable>(_ value: T) throws -> Data {
        try GzipDeflater.compress(JSONCoding.encoder().encode(value))
    }

    public static func unpack<T: Decodable>(_ type: T.Type, from data: Data) throws -> T {
        try JSONCoding.decoder().decode(type, from: try GzipDeflater.decompress(data))
    }
}

/// An Autonomous job for the runner on the computer (instead of a GitHub Actions run). Its record
/// stays in the private MAIPA-G-data repo, as before, so the phone follows it the same way.
public struct VMJobRequest: Codable, Sendable, Hashable {
    public var jobID: UUID
    public var targetRepository: RepoRef
    public var targetRef: String
    public var dataRepository: RepoRef
    public var dataBranch: String

    public init(jobID: UUID, targetRepository: RepoRef, targetRef: String, dataRepository: RepoRef, dataBranch: String) {
        self.jobID = jobID; self.targetRepository = targetRepository; self.targetRef = targetRef
        self.dataRepository = dataRepository; self.dataBranch = dataBranch
    }
}


/// Files a reply on the computer made (send_file, show_computer_picture) live in the run's folder
/// under `data/`, at the same `media/…` path the chat refers to. The phone copies each one into
/// its own data folder before it shows the step, and before the run's folder is removed.
public enum VMMedia {
    public static let folder = "data"

    /// The made files in a turn that the phone doesn't have yet, with where each comes from.
    public static func missingResults(in turn: AssistantTurn, dataDirectory: URL) -> [GeneratedImageResult] {
        var seen = Set<UUID>()
        return turn.steps.flatMap { $0.generatedImages ?? [] }.filter { result in
            let reference = result.attachment
            return seen.insert(result.id).inserted && SnapshotStore.isSafeRelativePath(reference.path) && reference.path.hasPrefix("media/")
                && !FileManager.default.fileExists(atPath: dataDirectory.appendingPathComponent(reference.path).path)
        }
    }

    /// Brings one made file to the phone: from MAIPA-G-data's files release when the computer put
    /// it there (checked by size and SHA-256), otherwise through the computer's command tool.
    /// Throws with the real reason, so the card can say it and offer Retry.
    public static func bring(_ result: GeneratedImageResult, runID: String, computer: ComputerControl?, github: GitHubClient?, into dataDirectory: URL) async throws {
        let reference = result.attachment
        guard SnapshotStore.isSafeRelativePath(reference.path), reference.path.hasPrefix("media/") else {
            throw ToolInputError("The file's place on the phone isn't safe to write to.")
        }
        let target = dataDirectory.appendingPathComponent(reference.path)
        try FileManager.default.createDirectory(at: target.deletingLastPathComponent(), withIntermediateDirectories: true)
        if let relay = result.relay {
            guard let github else { throw ToolInputError("Connect GitHub to bring \(reference.name) to this phone.") }
            let partial = target.deletingLastPathComponent().appendingPathComponent(".\(UUID().uuidString).download")
            defer { try? FileManager.default.removeItem(at: partial) }
            try await github.downloadReleaseAsset(relay.repo, assetID: relay.assetID, to: partial)
            let size = ((try? FileManager.default.attributesOfItem(atPath: partial.path)[.size]) as? Int) ?? 0
            guard size == relay.size else { throw ToolInputError("\(reference.name) came down cut short (\(size) of \(relay.size) bytes).") }
            guard try Hashing.sha256Hex(fileAt: partial) == relay.sha256 else { throw ToolInputError("\(reference.name) came down damaged (its checksum doesn't match).") }
            if FileManager.default.fileExists(atPath: target.path) { try FileManager.default.removeItem(at: target) }
            try FileManager.default.moveItem(at: partial, to: target)
            return
        }
        guard let computer else { throw ToolInputError("The computer isn't connected, so \(reference.name) can't come over yet.") }
        let data = try await computer.readFile(homePath: "\(VMRun.folder(runID))/\(folder)/\(reference.path)", maxBytes: 260 * 1024 * 1024)
        try data.write(to: target, options: .atomic)
    }
}
