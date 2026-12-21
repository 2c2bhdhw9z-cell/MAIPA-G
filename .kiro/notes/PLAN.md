# MAIPA-G plan

**Status (21 December 2026, afternoon Eastern): this batch ("His screenshots of 21 December 2026", at the end) stops a chat's screenshots from pushing replies onto the phone, keeps connector sign-ins (Cloudflare) alive on the computer, lets GitHub API calls carry a body with any AI, and stops the AI spending whole steps on the chat's status. Build 219 is out. The Context circle dropped at each new reply because earlier replies' tool output was cut; he chose Kiro's way ("like you"), so the next build keeps everything until compaction at 80% (end of the file).**

Confirmed on the owner's phone with build 55 (4:04 PM), build 59 (6:42 PM), and build 60 (7:20 PM):
saving works (Settings and the side menu showed "Saved just now", and the 173 MB Continuum .ipa is
in MAIPA-G-data's files release), the chat computer ran a real command through Sprites' `exec` (with
all green checks on GitHub, OpenRouter, Saving, Hugging Face, Sprites MCP Server, and GitHub Actions),
the clean Home screen and `+` menu are live, huge pastes turn into `Pasted text.txt` attachments,
and keyboard dismissal works without the `Done` button. Stability 3 is done.

Built since then:
- Build 56 (PR #12): Check everything, Recently Deleted and Unreadable files open inside Settings;
  the Computer list shows only connectors that can run commands; tool setup starts by itself.
- Build 57 (PR #13): the Sprite is held awake with Sprites' Tasks API while tools install (a Sprite
  pauses 30 seconds after the last command, which froze build 56's setup); Check everything shows
  the setup step and any tools that failed; Hugging Face's sandbox tool doesn't make it a computer;
  Edit memories opens inside Settings.
- Build 58 (PR #14, confirmed working on phone): chats work again after capping OpenRouter `models`
  at 3 items.
- Build 59 (PR #15, confirmed on phone): upgraded chat and Autonomous system prompts; folded the
  Home shortcut strip and the row under the message box into the `+` menu, aligned the AI/Thinking
  pills, and moved OpenRouter balance to the side menu and context ring popover; capped long user
  bubbles with a chunked `Full message` sheet, auto-converted 20,000+ character pastes into text
  attachments with paginated `read_attachment` up to 25 MB, and stopped dropped server connections
  from falsely claiming `This iPhone is offline`.
- Build 60 (PR #16, confirmed on phone): moved memory stars off message text (beside user bubbles
  and into the bottom footer of AI replies); moved the unlabeled top-bar `Compact` icon into the
  `+` menu and Context ring popover with plain-English status; added live status and a direct
  download button under `Check for a new build` in Settings; removed the floating keyboard `Done`
  pill and added app-wide keyboard dismissal on downward swipe, outside tap, or screen/sheet
  switches.
- Build 61 (PR #17): kept the chat computer (`mcp-maipa-g`) awake until its one-time tool install
  finishes (added `POST /v1/tasks`, `sprite-env curl`, `sudo curl`, and `/.sprite/bin` to
  `setup.sh`, plus an automatic 20-second app-side keep-awake ping while setup runs, live 15-second
  step refresh in `Check everything`, and recursive JSON output parsing so `Now: …` always shows);
  enabled selecting multiple photos (up to 20, ordered) and multiple files at once in the `+` menu;
  changed Side Menu `Agents` and `Workflows` taps to open runnable detail screens with plain-English
  explanations instead of `… copy` editors (with swipe-to-delete on custom copies); and fixed
  swipe-to-delete buttons to be red (`Theme.danger`, `allowsFullSwipe: false`) and replaced broken
  iOS 26 floating speech-bubble confirmation popovers with centered alerts that always include a
  `Cancel` button.
- Build 65 (PR #18): added 107 first-class app connectors and Apple iPhone integrations (`Apple
  Calendar`, `Apple Reminders`, `Apple Contacts`, `iCloud Drive`, `Apple Mail`, `iMessage`, `Apple
  Notes`, `Apple Music`, `GitHub`, `GitLab`, `Bitbucket`, `Linear`, `Jira`, `Confluence`, `Vercel`,
  `Cloudflare`, `Supabase`, `Firebase`, `AWS`, `Netlify`, `Render`, `Sentry`, `Datadog`,
  `PagerDuty`, `PostgreSQL`, `MongoDB`, `Redis`, `Airtable`, `Snowflake`, `Gmail`, `Google
  Calendar`, `Google Drive`, `Google Docs`, `Google Sheets`, `Google Slides`, `Google Tasks`,
  `Google Contacts`, `Google Meet`, `Microsoft 365`, `Outlook`, `OneDrive`, `SharePoint`, `Word`,
  `Excel`, `OneNote`, `Teams`, `Notion`, `Obsidian`, `Coda`, `Evernote`, `Capacities`, `Slack`,
  `Discord`, `Telegram`, `WhatsApp`, `Zoom`, `Loom`, `Fireflies.ai`, `Otter.ai`, `Trello`, `Asana`,
  `Monday.com`, `ClickUp`, `Todoist`, `Basecamp`, `Smartsheet`, `Dropbox`, `Box`, `Mega`, `Amazon
  S3`, `Figma`, `Canva`, `Miro`, `Spotify`, `YouTube`, `ElevenLabs`, `Brave Search`, `Google
  Search`, `Perplexity`, `Tavily`, `Exa`, `Wikipedia`, `ArXiv`, `Reddit`, `X`, `Hacker News`,
  `NewsAPI`, `Puppeteer`, `Playwright`, `Firecrawl`, `Jina Reader`, `Salesforce`, `HubSpot`,
  `Zendesk`, `Intercom`, `Stripe`, `Shopify`, `PayPal`, `QuickBooks`, `Zapier`, `Make`, `n8n`,
  `Pipedream`, `Hugging Face`, `Custom Webhooks`, and `Custom MCP`) with Keychain-only token/header
  support and live-chat package execution over `mcp-maipa-g`; grouped consecutive thinking blocks
  and tool calls into one Arena + Kiro collapsible activity card; added offline visual `mermaid`
  diagram rendering with `Chart | Code` toggle and full-screen pinch-to-zoom; fixed the side-menu
  chat switch scroll fling into blank space; removed the workflow auto-detector and enabled
  `+ -> Autonomous` inside chats with `Auto` or any chosen model plus read-only helper agents and
  background suspension/auto-resume; fixed closed/merged PR `save_changes` errors; added staged
  file overlays across `read_file`/`list_files`/`search_code`, 7–40 char SHAs in `read_repo_file`,
  OpenRouter HTTP 400 retry recovery, and 5 hard-coded prompt-injection security locks verified by
  `TrustBoundaryTests`.
- Build 66 (PR #19): replaced every generic SF Symbol stand-in in Connectors with authentic,
  official full-colour `@2x` (`52x52`) and `@3x` (`78x78`) `.imageset` logos (plus dark-mode
  variants for monochrome logos like Vercel, X, Render, Sentry, Sprites, ElevenLabs, Wikipedia, and
  Custom MCP) across all 107 built-in integrations — including official Apple app icons for Apple
  Calendar, Apple Reminders, Apple Contacts, iCloud Drive, Apple Mail, iMessage, Apple Notes, and
  Apple Music, dedicated product logos for Jira, Confluence, Bitbucket, Outlook, OneDrive,
  SharePoint, Word, Excel, OneNote, and Teams, and official brand logos for Stripe, Zapier, Vercel,
  Cloudflare, Supabase, Webhooks, Custom MCP, and every other connector; removed the SF Symbol
  fallback in `IntegrationIcon`; added automated checks in `scripts/check-regressions.py` and
  `TrustBoundaryTests` requiring a real bundled logo on every catalog entry; and fixed `Custom MCP`
  falsely showing `Connected · 6 tools ready` when `Hugging Face` MCP was connected.
- Build 69 (PR #20): added the unified `Workstation` (`Canvas | Files | Changes`) in the top bar
  and `+` menu with an infinite pan & pinch-to-zoom `Canvas` (`1%–300%`) rendering every file type
  (photos, `PDFKit` page-1 previews, Markdown/code/log snippets, Mermaid charts, `.zip`/`.ipa`/`.p12`/
  `.ips`/Office badges, repo files, and computer files), an Arena-style expandable `Files` folder
  tree, and a Kiro-style `Changes` diff/PR review screen; replaced the AI model picker with a
  card-based selector searching all OpenRouter models (including `openrouter/*`, image-capable, and
  empty-modality entries, plus custom `maker/model` slugs, `★` pins, recents, Sort, and Maker
  filters); added Arena-style 2-column message-bar attachment chips and Grok-style swipeable fanned
  photo stacks in chat without naming photo chats `Photo 1.png`; added the `[ 🌐 N sources ]` pill +
  `Sources` sheet and chat/turn timestamps; trimmed `Connectors` to the 81 working mobile-ready
  integrations (`72` direct iPhone + `9` Sprite computer) and removed the uncurated `Open MCP
  Registry` tab; lowered top bar pills slightly and fixed Light Mode icon contrast; fixed the `↓`
  scroll-to-bottom button, `Add it / Throw away` bottom-bar overlap, closed `SideMenu` landscape
  bleed, direct computer wake commands, and streaming/thumbnail/scroll performance.
- Build 75 (PR #21): gave every top-bar button (`MenuButton`, Workstation, Context ring, `+` New
  chat), the `↓` jump-to-bottom pill, and every Workstation Canvas button full 44×44 tap targets
  without iOS 26 container-level interactive Liquid Glass eating child taps; added a frosted header
  backdrop on `ChatScreen` and iOS 18 `ScrollPosition(edge: .bottom)` + two-pass anchor scrolling
  so one tap on `↓` reaches the bottom of long replies; made Workstation Canvas `+` (`Add files`)
  and embedded `PhotosPicker` work whether Workstation is opened from Home or inside a chat;
  replaced `Fit all` with `Arrange` (auto-arranges cards into a readable grid) and `Center`;
  switched Canvas/Files image previews to `ZoomableImageCanvas` starting fitted at `1×` (`1×–5×`
  pinch/double-tap zoom); prevented Cloudflare `413 Payload Too Large` and raw HTML error dumps via
  `1600px` JPEG wire compression, a `9 MB` `Transcript.fit` wire-byte cap that trims older turns'
  inline media first, automatic `413` shrink-and-retry, and plain-English HTML error sanitization;
  replaced the broken `api.githubcopilot.com/mcp/` GitHub connector (`404` / raw Keychain JSON bug)
  with direct `builtin:github` tools (`search` + `api_request` against `https://api.github.com`)
  backed by the signed-in GitHub App session or a Personal Access Token; and added full end-to-end
  multi-provider AI gateway support alongside OpenRouter for `OneProvider`, `SayGM`, `TeamoRouter`,
  `OmniRoute` (`Cheaper Inference` + self-hosted URLs), and custom OpenAI/Anthropic-compatible
  gateways across Settings, Model Picker (with official provider logos), Chat, Image generation,
  Health Check, and Autonomous cloud runs.
- Build 76 (PR #22): unlocked the full selected model context window (1M–2M+ tokens without the old
  60K/150K/300K/0.75x caps), full max output capacity, full thinking levels (`Low`–`Max`, never
  silently downgraded), and unthrottled tool steps/file reads; replaced character-chopping
  compaction with structured AI session summarization + one-tap `Restore full memory` undo and
  overhead-aware context tracking; enabled live mid-run steering in `Composer` (`■` Stop + `↑`
  Send) and parallel `launch_helpers` sub-agents (including custom `Agents`) directly in chat;
  brought full catalog/pricing/cache-price/single-header-auth/live-USD-balance parity across
  `OpenRouter`, `OneProvider`, `SayGM`, `TeamoRouter`, `OmniRoute`, and `Custom` (including native
  `/v1/messages` prompt caching and mandatory adaptive thinking on Claude Opus 5.5); added
  automatic OAuth token refresh + origin-root discovery + foreground auto-reconnect for `Sprites`
  and remote MCP connectors, plus lazy Sprite wake; excluded estimated Sprite compute time and paid
  web search from free AIs so free replies stay `$0.00` and auto-continued empty tool/reasoning
  turns so replies never end blank; fixed `SideMenu` slide-close oscillation via `.global`
  coordinate space, snapshot-cached persistent/collapsible Mermaid diagrams in chat and
  `Workstation` `Canvas`, responsive multi-column `Arrange` grids + persisted zoom/pan + live
  staged files in `Workstation`, preserved chat scroll across switches with an exact `visibleRect`
  `↓` button, collapsible large attachment trays, calm retry indicators, and clean web `Sources`.
- Build 80 (PR #23): added Kiro's 5 sub-agent roles (`Context Gatherer`, `General Task Execution`,
  `Semantic Reviewer`, `Introspect`, `Custom Agent Creator`) + `.kiro/agents` repo loader +
  `create_custom_agent`, role-scoped tool isolation with live `Sub-agent: <Role> · <N> tools`
  streaming cards, and clean `cancelled` handling on Stop; added Kiro's 5-node `WorkflowEngine`
  (`agent`/`step`, `sequence`, `repeat` with `onMaxIterations` `pause|continue|fail` +
  `containsText`, `parallel` `joinPolicy`, and `watch`) with per-step model & thinking-effort
  overrides, `<workflow_step_output>` untrusted boundaries, `send_message`, chat tools
  (`run_workflow`, `inspect_workflow`, `save_workflow_definition`, `update_workflow`), inline
  `ACTIVE WORKFLOWS` tree cards, and the `Workstation` `Workflows` tab with live steering and
  paused model switching; fixed the `Composer` blank-space attachment tray (`IMG_7695`) and raised
  file attachments to `250 MB` with zero-copy URL streaming/slices, off-main-thread camera
  downscaling, and `.ipa` store mode in `DataExport`; added AI `Workstation` tools
  (`list_workstation_files`, `read_workstation_file`, `write_workstation_file`) and `run_command`;
  upgraded `edit_file` (`old_text`/`new_text`) + `append_file` + unified `@@` diffs + commit
  advancement/rebasing across sync/undo; added OpenRouter `/api/v1/images/models` + pure-image
  chat turns + `/chat/completions` `message.images`, `thinkingmachines/inkling:free` allowlisted
  headers, 60s `429` auto-wait, external-gateway PDF text extraction & older-media stripping on
  text-only model switches, vision `read_file` on repo images, authenticated `.ipa` downloads in
  `JobsScreen`, and child-sheet navigation fixes across `ConnectorsScreen`, `FilesScreen`, and
  `WorkstationScreen`.
- Build 81 (PR #24): added dedicated Kiro Sub-Agent Cards (`SubagentCardsGroupView` / `SubagentItemCard`
  + `SubagentRunItem` + `ToolLiveUpdate` streaming in `AgentLoop` / `LaunchHelpersTool`) directly in
  chat so every sub-agent is tappable immediately while running, after stopping, on error, and after
  completing (showing its role, model, status, live action counter, exact `TASK`, full numbered
  `ACTIONS` list without `.prefix(8)` truncation, live `THINKING`, and `LIVE OUTPUT` / `REPORT` with
  backward-compatible fallback for Build 80 `launch_helpers` turns); upgraded `Context Gatherer` and
  `General Task Execution` from `.quick`/`.fast` skim policies to `.hard`/`.automatic` (`maxSteps: 400`,
  `allowAskUser: false`, wired `ReadOtherRepositoryFileTool` + `InspectWorkflowTool`, and explicit
  line-1-to-EOF non-skimming instructions); eliminated the `0x4d69d4` `values[index]!` force-unwrap
  crash and outer-`var` task-group mutations across `AgentExecutor` and `WorkflowEngine` plus sibling
  error isolation so one failed sub-agent never crashes or drops completed siblings; replaced cold-launch
  `resumeInterruptedTurn()` with `settleInterruptedTurnOnLaunch()` so crashed/closed `"running"` chats
  settle cleanly to `"stopped"` instead of auto-looping on startup; and isolated `BGTaskScheduler`,
  `UNUserNotificationCenter`, and `PHPhotoLibrary` callbacks into `nonisolated` static helpers to
  eliminate Swift 6 `@MainActor` background-queue `SIGTRAP` crashes.
- Build 84 (PRs #25–#26): implemented true Kiro non-stopping `Steer` / `Queue` / `Stop` mid-turn controls
  (`Steer` injects guidance into the active `AgentRun` without `finishAfterCurrentStep()` or `cancel()`,
  persists `AssistantStep.steeredMessages` in `Transcript.messages` across multi-step turns, renders
  inline `Steered:` banners, and handles end-of-turn steer races via `drainUnconsumedSteering()`;
  `Queue` persists `QueuedFollowUp` items on disk to run sequentially after the active turn finishes and
  restores text + attachments to `Composer` on cancel/edit; explicit `Stop` cancels the active turn);
  wired iOS 26 `BGContinuedProcessingTask` (`dev.maipag.app.autonomous`) for active chats/sub-agents,
  guarded `BackgroundGrace` expiry with `Thread.isMainThread` and `isContinuedProcessingActive`, added
  4-second periodic `ChatSession` saves, and preserved completed `SubagentRunItem`s across `AgentLoop`
  -> `HookedTool` -> `LaunchHelpersTool` resume instead of wiping finished sub-agents back to `0`;
  kept full parallel sub-agent execution completely unthrottled while fixing the 600-char live-thought
  signature freeze, immediate structural `emit` on every action/status change, stable `\(callID)-sub-N`
  card IDs from start to finish, and single-tree `SubagentItemCard` layout (`LazyVStack`, zero
  `ViewThatFits`); added `AIProviderEndpoint.sanitizeAPIKey` + eye reveal toggle across all providers;
  and settled stale `.running` synced chats in `ChatLibrary.reloadFromDisk()`.

Still not done: Stability 11 (about 250 silent `try?` failures remain), necessary item 4 (sandbox
for downloaded connectors blocks all network, so npx/uvx connectors can't install), and necessary
item 6's leak test (deleted on the owner's order). Waiting on the phone: Stability 10, 31, 33, 34
and 35 (chat-computer features) and 14 (the owner has to add the GitHub app's Plan permission).
Cancelled by the owner: Stability 40 and necessary item 8 (the screenshot job was deleted at 2:40
PM). The 37 items finished before noon were spot-checked, not re-audited sentence by sentence.**

## Batch of 11 November 2026 (owner OK'd; one build)
Found from the owner's error log and chats of 11 November, then fixed:
1. **Try again threw away work.** A dropped connection got two quick retries (3 s) and the turn was
   wiped by Try again. Now: about a minute of retries (two when offline), any failed reply that did
   work is marked stopped-early, and Try again carries on with its tool results kept.
2. **The computer.** Sprites' `exec` puts the command in the web address, so long scripts got
   "Sprite returned 414" (staged-file sync, the reply hand-over, the runner install). Long scripts
   and files now go through Sprites' `file_write` tool (short commands when there's none). Private
   repos are copied with a read-only one-repo token from a file deleted before git starts (they
   were never copied: "cd: …: No such file or directory"). The `.bashrc` bind warnings and Sprites'
   control bytes are taken out of output. The follower keeps trying after lost contact.
3. **Backups.** Each file's content is uploaded once (one IPA was attached 18 times), slow uploads
   keep the save alive by their size, and a file that would pass the pass's byte budget waits.
   Existing copies are left: GitHub already stores identical files once.
4. **"Sign in to GitHub again" was false.** A refused installation token is dropped and the request
   sent once more; tokens renew 15 minutes early; the computer gets tokens with 50+ minutes left.
5. **Main or PR follows what the person says** (`set_saving_style`, remembered for every chat, plus an
   "Every repo" switch in Settings). A direct save the person asked for doesn't ask again; one that
   comes only from a repo's rules file still does. Owner's 5 November instruction ("only ever push
   main") becomes the starting rule.
6. **Live app preview** (`app_preview`): the chat computer runs the repo's Expo (or Vite, Next, plain
   site) dev server behind a Cloudflare quick tunnel (cloudflared 2026.10.7, sha256-checked). The chat
   gets an Open preview card (in MAIPA-G) and Open in Expo Go. Public address only while it runs;
   stops after 2 hours. Tested for real on a blank SDK 58 Expo app: web page, Expo Go manifest and
   the iOS bundle all load through the tunnel. `EXPO_PACKAGER_PROXY_URL` uses port 8443 (expo/expo#51990).
7. **Pictures and video.** No Make a picture screen: pictures are made and changed in the chat, and a
   picture opened from the chat has Describe a change, Redo, Video, Save and Share. The model is picked
   for the job (editing model for edits, best general one for new pictures) unless the person names
   one (`list_media_models`). `generate_video` (OpenRouter's video API). Pictures go to and from the
   computer (`copy_picture_to_computer`, `show_computer_picture`) for exact edits there. A picture's
   cost was counted twice; now once. Picture requests stay on the phone, where the picture tools are.
Not done (owner: "No appetize shit for now"): a real iPhone simulator preview (VibeCode-style).

## Follow-up of 11 November 2026 (owner, after testing build 168)
- "It shouldn't take 4 minutes": the red recolour went through the computer (9 steps at Extra high,
  3m 23s) because the prompt said picture models were the wrong tool for colour swaps. Now a picture
  request is one `generate_image` call in the first step, thinking is capped at Low for picture and
  video replies, and the computer is only for exact pixel work.
- Steer: "It's not a thing you select, it just steers." The Steer/Queue switch is gone: a message
  sent while a reply runs steers it; one with attachments runs right after.
- Files in the chat (his screenshot of another app handing over an .ipa): `send_file` gives a
  GitHub artifact, release asset, download or computer file as a card with Share (open in the
  sideloading app or Files). Files made on the computer come to the phone with each state.
- Picture screen and chat picture made cleaner: full-screen zoomable picture, round Redo, Video,
  Save, Share buttons, the prompt behind a tap, the model's name instead of its id, and the change
  box pinned at the bottom.
- Thought titles showed glued with asterisks ("**A****B**"); they show as bold lines now.
- Owner's answer on the computer and GitHub ("however you work"): the app's GitHub key stays on the
  phone, as Kiro would. When an hour-long token runs out on the computer, the reply waits up to 10
  minutes for the phone's next one instead of failing.

## Second follow-up of 11 November 2026 (owner, after testing build 170)
- "Send me the deb" took 19 minutes: send_file asked GitHub for the artifact zip as
  `application/octet-stream`, GitHub answered 415 (artifacts must be asked for as JSON), and the AI
  rebuilt the tweak from source on the computer. Fixed, and github.com run/release links work too.
- "You don't ask to run commands" / "you're not on autonomous and I haven't had to do that": tools
  never ask, in Autopilot or Supervised (Supervised still means reviewing file changes before they
  are saved). Only destroying a machine, repo, account or database still asks. Sub-agents and
  workflow steps run their tools too instead of failing on "needs approval".
- Picture screen Edit, Redo and Video go straight to the picture or video model with no chat model
  in between; other picture replies end once the picture is made. Models show by name.

## Third follow-up of 11 November 2026 (owner, after testing build 171)
- A short chat sent a 254k-token prompt: every old tool result (GitHub pages, file reads,
  attachments, about 700k characters in the vellum chat) was re-sent in full on every step. Now the
  current turn keeps tool output whole, the last few messages keep 6,000 characters of each, and
  older ones keep 1,500 (`Transcript.condensed`). The AI can read again if it needs more.
- "It's supposed to be auto compacting" / "the model's context is a million, and so is yours": the
  chat compacts by itself only when it passes 80% of the chosen model's real context window, not at
  a fixed smaller number.
- "Settings cleaner and prettier": the main page is now iPhone-Settings style, a header card and
  coloured icon rows with their current value, each opening its own page.
- His "recent photos" never arrived: pictures sent while a reply is running don't come through, only
  the text. He needs to attach them to a normal message.

## Fourth follow-up of 11 November 2026 (owner, after testing build 173)

### Fixed in build 175 (found from his chats and diagnostics in MAIPA-G-data)
- **Picture edits failing ("The service is temporarily unable… retry shortly", 7 times).** The picture
  model MAIPA-G picked was on TeamoRouter, whose `/images/edits` kept answering HTTP 500, and nothing
  retried or tried another model. Now `generate_image` tries once more after a short wait, then the
  next best picture model, the same model on another provider first (OneProvider's
  gemini-3-pro-image worked every time the chat model picked it). A 500 that says "temporarily"
  counts as a service that's down for a moment for chat replies too. A failed picture shows as
  failed instead of spinning under the error.
- **Follow-up picture edits.** "No, I said purple gold" went to the picture model on its own, so it
  guessed. Edits now carry the changes asked for earlier in the chat.
- **The AI never saved a memory.** Almost every reply runs on the computer, and the runner there had
  no memory tools and told the AI memories weren't available. It has them now, and what it saves
  comes back to the phone's Memories. The prompt now tells the AI to save preferences, rules and
  corrections without being asked, like Kiro's learnings (it only said it "may").
- **"Lost contact with your computer."** The phone follows a reply on the computer through Sprites'
  connector with a sign-in that renews about hourly, and renewal tokens work once. Two sessions (or
  two calls at once) renewed with the same token, the second got "Refresh token not found", and
  the reply's follower kept that dead session for good. Now there's one renewal at a time, the
  newest sign-in is always read from the Keychain, every call uses the current session, a broken
  session is rebuilt, each check gives up after 45 seconds, and time the phone was asleep isn't
  counted as the computer being gone. A refused sign-in says to sign in again instead.
- **Commands stuck for 15 minutes.** A command that started a server in the background
  (`expo start … &`) looked busy until its time ran out, because the background server kept the
  command's watch file open. Commands now run in a shell that lets go of it first (checked on
  Linux: 25 s before, 0.1 s after). Exit codes on the computer were also always 0, so a failed build
  looked fine to the AI; they come through now.

### OK'd by him ("1-4 yes"), built in the next batch
1. **Settings, really cleaned up.** Main page: Accounts (GitHub, GitLab), AI (providers and
   spending), Computer, Memories, Appearance, About (build, updates, backup, Check everything).
   Gone: the per-repo "Save straight to branch" list (the AI sets it when told, and repo rules
   decide), the inline GitLab form (one Connect GitLab row instead), the computer's cost and machine
   name, the Features switches, the website-preview host list (managed from the preview), and the
   long status lines in AI providers (one row each with its balance; details inside).
2. **Workflows removed, the way Kiro works.** No workflow library, no Workstation Workflows tab, no
   run_workflow tools or auto-routing. The AI plans the work itself, runs sub-agents, and Spec mode
   covers structured work.
3. **Jobs, the way Kiro does them.** Autonomous is a switch in the composer when starting a chat. An
   autonomous chat runs on the computer to the end by itself and shows in the normal chat list with
   its status (Working, Needs you, Done, Failed) and a one-line description. No separate Jobs screen.
4. **Sub-agents, the way Kiro does them.** The AI calls a sub-agent by name (context gatherer,
   general task, reviewer…) with a task, several at once. Each shows in the chat as its own card:
   its name, what it was asked, live progress, and its report, collapsible. They also work in
   replies on the computer (they don't exist there now).

### His answers
1. "1-4 yes."
2. "These. Literally circled": the same thing in both screenshots, the GitHub mark. On Kiro it's on
   the repo chips under the message box; in the other app it's in front of GitHub links in replies.

### Built in this batch
- Settings: Accounts, AI, Computer, Memories, Appearance, a Notifications switch, About (version,
  updates, backup, Check everything, technical details folded away). Gone: per-repo saving
  switches, the inline GitLab form, the computer's cost and machine name, Features, the preview
  host list, the four motion switches (one Motion switch now) and the long provider lines.
- Workflows: the library, its editor, the Workstation tab, the chat card, the workflow tools and the
  auto-routing are gone. The prompt says to plan the work itself and use sub-agents.
- Jobs: an Autonomous switch under the message box, kept with the chat. The chat list shows each
  chat's status like Kiro's sessions (Working with what it's doing, Needs you, Failed, Stopped) and
  a bolt for autonomous chats. The Jobs pill, the + menu's Jobs row and the Jobs sheet popping up are
  gone; Autonomous no longer needs turning on in Settings.
- Sub-agents: `invoke_sub_agent` (name, prompt, explanation), one per call and several at once, with
  Kiro's context-gatherer, general-task-execution and semantic-reviewer plus repo and custom agents.
  Each is its own card in the chat with its explanation. They now work in replies on the computer.
- GitHub marks: on the repo chip under the message box, and in front of GitHub (and GitLab) links in
  replies. Bare https addresses in replies are tappable links now.
- Videos (his message: "OpenRouter reported no remaining credits… OneProvider and TeamoRouter are
  connected, but this video tool still doesn't expose a route through them"): OneProvider's Kling
  3.0 and 3.0 Turbo are offered, and a video falls back from OpenRouter to them. OneProvider
  doesn't document its video address, so MAIPA-G tries OpenAI's /videos and then
  /video/generations and says plainly if neither exists. TeamoRouter lists no video models.

## Fifth follow-up of 12 November 2026 (his 15 screenshots after build 176, no words)
Found from the chats in MAIPA-G-data and fixed:
- Videos: OneProvider refused every video from a picture ("request body must be a JSON object", the
  app sent a form upload), and its Kling answered 200 with a job the app couldn't read. Video
  requests are JSON now, the job id and status are read in the shapes gateways use (Kling's
  `data.task_id`, `task_result.videos`), both check addresses are tried, a 200 without a job says
  what came back, and one Kling model down (Turbo, 502) no longer rules out the other.
- On the computer, any command over 128 KB failed ("Argument list too long"), so syncing the
  bun.lock stopped three times and an SDK 58 upgrade took 38 minutes. Long scripts run from a file.
- Replies on the computer had no prices ("price unknown"): its AI client lacked the price list.
- Sub-agents on the computer couldn't be steered ("What is taking so long" waited 31 minutes); they
  share the reply's steering now. Sub-agents think at most High, and one that goes quiet after real
  work carries on once instead of showing Failed (two did at Max, after 16 and 18 actions).
- Commands show what they ran ("bun install --frozen-lockfile", "Failed: …") instead of
  "mcp-maipa-g · ran command".
- list_workstation_files printed all 6,613 names (a 200k-token prompt that then went silent) and
  left out the repo's 1,974 files without saying. It gives the total and kinds, 200 names a page,
  searches, and counts the repo files the screen shows.
- A tool's output read as one very long line showed as an empty grey box; it wraps now.
- Sub-agent "Thinking live" titles showed glued with asterisks.
- A runner that dies says why, from the last lines of its log (the first SDK 58 reply ended with
  only "the runner stopped").

## Sixth follow-up of 12 November 2026: find another way, like Kiro
Owner: "aren't you able to fix commands if a command doesn't work, like do it another way or write
your own command to do the same exact thing… can mine do that? I'm trying to get everything as
close to how you function." Then "Yes" to the proposal. Built:
- The prompt tells the AI to get the same result another way when a tool or command fails (another
  command or tool, smaller pieces, its own script on the computer), to do a broken MAIPA-G tool's job
  by hand, and to ask only when there's truly no other way, saying what it tried.
- The second identical failure carries a note telling the AI exactly that, and a third identical
  try isn't run (it was the fourth). In the SDK 58 chat the same broken sync ran four times.
- Each such repeat goes into the diagnostics ("tool X failed twice"), so the tool gets fixed.

## Seventh follow-up of 12 November 2026: videos ("Still can't do something so simple")
Kling 3.0 on OneProvider was working the whole time. Every request got `{"request_id":"task_…"}`
back, and MAIPA-G didn't know that name for a job id, so it threw each started video away and
called it a failure (11 times in the Logo flipped chat; OneProvider charges when a video finishes,
so those may have been paid for). OneProvider's video guide (docs/guides/video-generation) gives the
exact API; MAIPA-G now follows it: POST /v1/videos/generations, poll /v1/videos/generations/{id}
(pending, done, failed), download from `video.url`, a path on OneProvider's own host. Only what it
takes is sent (5 or 10 s, 16:9 or 9:16, 720p or 1080p; a square ask was a 400 three times), with its
prices. `generate_video` takes `video_job` to collect a video that was already started instead of
paying for a new one. Kling 3.0 Turbo answered 502 (OneProvider's "temporarily unavailable") on
every call, so that one really was down.

## Eighth follow-up of 12 November 2026 ("more failures than things just working")
- The Video button made a mountain lake from the mascot: it sent a fixed "gentle motion" prompt
  with the picture to Kling on OneProvider, whose API takes words only, so the picture was ignored.
  Now the Video button goes through the chat's AI (it sees the picture and what was asked before),
  a picture never goes to a words-only model (the AI is told to describe the picture instead),
  OneProvider's Kling is listed as words only, and the price comes from OneProvider's list.
- The AI said "Made a video" without seeing it. Now three stills (start, middle, end) come back
  with every video, and it's told to check them against the ask and say plainly when it's wrong.
- The live preview waited ten minutes, twice, on an Expo server that had gone quiet. It gives up
  after two minutes of no new output, with the server's last lines, and says not to start again.

## Ninth follow-up of 12 November 2026 ("Can't reach your computer", Thinking… forever)
- The runner on the computer crashed three times today (exit 134, "deallocated with non-zero
  retain count… dangling reference"), each while a sub-agent was reading web pages. Reading a page
  made a new URLSession and freed it straight after; Linux Foundation with a recent libcurl aborts
  on that (swift-corelibs-foundation#5203, fix in review as #5491). Pages now share one session
  for the life of the runner, and connector sessions keep their old transports instead of freeing
  them.
- When the phone couldn't reach the computer on picking a reply back up, it tried once and left
  the reply on "Thinking…" with nothing trying again. It now keeps trying (3 s, 5 s, 10 s… up to
  30 s apart) for 20 minutes, then says so and offers Retry.

## Tools MAIPA-G must have (owner, 29 October 2026, 4:30 PM)
He listed Arena's agent tools (bash, write_file, web_search, read_file, fetch_page, list_files,
ask_user, generate_image) and Kiro's (read_file, list_directory, file_search, grep_search, code,
fs_write, str_replace, fs_append, delete_file, execute_bash, remote_web_search, web_fetch,
invoke_sub_agent, disclose_context, introspect): **"Whatever tools it doesn't have I want."**
- Already in every chat: read_file (text), list_files (also finds files by name pattern, like
  file_search), search_code, create_file, edit_file, delete_file, save_changes, web_search,
  read_web_page, ask_user, generate_image, add_memory/edit_memory, read_attachment, connector
  tools. `launch_helpers` exists, but only for agents and workflows. `run_shell` exists, but only
  in Autonomous.
- To add to every chat:
  1. **run_command** (bash / execute_bash): a real shell on the chat computer (report 5's design).
  2. **append_file** (fs_append).
  3. **Images in read_file**: show repo pictures (PNG, JPG and so on) to AIs that can see them.
  4. **code**: symbol search, file outlines, structural (AST) search and rewrite across
     languages, plus language-server go-to-definition, references, rename and diagnostics. Runs
     on the chat computer (ast-grep/tree-sitter and language servers), with a simple on-phone
     outline when no computer is set.
  5. **Helpers in chats** (invoke_sub_agent): `launch_helpers` for normal chats, each helper with
     a fresh context.
  6. **load_context** (disclose_context): load `.kiro/steering` files and `.kiro/skills/*/SKILL.md`
     on demand, honouring always/auto/manual inclusion.
  7. **introspect**: answer questions about MAIPA-G itself. Owner picked option 1 (4:40 PM): help
     pages plus live app status. (a) Help pages built into the app, one per screen, button and
     setting, plus how saving, jobs, connectors and the computer work, updated in every build so
     they match the installed version; the tool searches and reads them. (b) A read-only
     live-status tool: what's connected (GitHub, OpenRouter credit, each connector's state), the
     chosen AI, the chat computer setting, saving status with its real error, and the jobs list
     (status, step, run link, failure reason). Never shows tokens or secrets. This also fixes
     report 12.
  8. **Regex search** (grep_search): check that search_code takes regular expressions; add them
     if not. List and search respect .gitignore and .kiroignore.

## Stability list (owner, 29 October 2026, 4:50 PM: "everything else ... that make it work and stable"; not built yet)
On top of reports 5-18 and the tools list. Kiro's suggested order: 1-11 first (no lost work, and
Kiro can read errors itself).
- Data: 1 the new-build check warns when anything isn't backed up (don't delete the app before
  installing); 2 one bad file can't abort the whole DataRepoSync commit (isolate per file, say
  which); 3 big media stored or compressed so it can't break sync, MAIPA-G-data kept small (prune
  old job logs); 4 Recently deleted (30 days) for chats, memories, agents and workflows; 5 Export
  everything to Files (zip); 6 the composer draft (text and attachments) persists; 7 unreadable
  stored files are quarantined, never overwritten.
- Diagnostics: 8 a redacted error log synced to MAIPA-G-data `diagnostics/` so Kiro can read real
  errors; 9 MetricKit crash and hang diagnostics saved the same way; 10 a Settings "Check
  everything" health check (GitHub, OpenRouter, saving, each connector, the computer, Actions)
  with fixes; 11 no catch-all error messages anywhere: always the real cause and the next step.
- Jobs: 12 a prebuilt, checksummed MAIPAGRunner release binary instead of `swift build` on every
  run (~95 s build, ~2.5 min to start); 13 no progress for 10 min → stuck, with Stop and Resume;
  14 show private-repo Actions minutes left (2,000 a month) and warn; 15 auto-update the
  `maipa-g.yml` added to target repos; 16 update `actions/create-github-app-token@v2` in
  `.github/workflows/agent.yml` (Node.js 20 deprecation warning in Built-Helion's run); 17 explain
  iOS's "Task failed" background banner in the app (which job, why).
- AI: 18 OpenRouter fallback models (`models` list) after repeated failures or a removed model,
  with a notice; 19 429 handling with Retry-After, and a clear free-daily-limit message; 20 loop
  guard: repeated identical failing tool calls → change approach or ask_user; 21 unknown tool
  name → reply with the real tool list; 22 cap connector (MCP) tool results (no cap today; repo
  tools have caps); 23 load repo rule documents on demand (today up to 20 × 20,000 characters go
  into every request, `SystemPrompt.swift`).
- Saving changes: 24 a diff view of staged changes (this turn or the whole branch), none today;
  25 a protected branch → side branch and PR automatically; 26 merge conflicts on Add it
  explained, with a fix offered; 27 show PR check status, ask before adding a failing one;
  28 keep line endings and encoding, refuse text edits to binary files; 29 big repos: large
  tarballs, Git LFS, submodules, snapshot cache size shown, low-storage warning, clear cache.
- Computer: 30 a per-command timeout, output cut to head and tail; 31 long commands in the
  background with the computer kept awake (Sprites Tasks API); 32 Stop also kills running
  commands; 33 staged changes synced onto the computer before tests run; 34 auto-recreate a
  missing or broken machine; 35 computer checkpoints (Sprites) and an approximate cost.
- Connectors: 36 refresh OAuth tokens before expiry and reconnect after a restart; 37 send only
  enabled tools, with per-connector tool switches (some connectors expose 50+).
- iPhone: 38 long chats render lazily, with downsampled images; 39 resume an interrupted turn
  when the app comes back; (40, the signing-expiry reminder, was removed by the owner on
  29 October: "No 40".)
- Safety: 41 deleting, direct saves to the default branch, risky commands and spending always ask,
  whatever the wording; 42 tool, web and connector text is data, never orders (prompt-injection
  guard); 43 redact tokens from saved chats (including build 25's clone URL).
- Tests: 44 a regression test for every bug found on 29 October, run in CI.
- From Kiro and Arena: 45 edit and resend an earlier message, retry any answer (rewind), and a
  Compact button; 46 hooks (actions on events, like running the tests after every save).

## Necessary things that were missing from both the app and this plan (30 October 2026)
The owner asked for everything MAIPA-G still needs that was not already planned. Kiro first read
"even in the plans" backwards and repeated the existing plan; this is the corrected, code-checked
list. These 13 requirements are additional to the tools, stability list and reports above.

1. **Clean old Autonomous secrets out of other repos.** Remember which repos received MAIPA-G's
   GitHub, OpenRouter and connector access. When an account or connector is removed or changed,
   Autonomous is disabled, or MAIPA-G is disconnected, delete or replace the affected Actions
   secrets in every repo. Say which cleanup failed and offer Retry. Today removing the last
   connector leaves its old secret behind, and no delete-secret operation exists.
2. **Lock each Autonomous workflow to a reviewed MAIPA-G version.** The small workflow in another
   repo calls an exact checked commit, not moving `main`, and passes only the named MAIPA-G secrets
   it needs, not every secret in that repo. The planned workflow updater advances that locked
   version after review. Today it uses `agent.yml@main` with `secrets: inherit`.
3. **Keep MAIPA-G's credentials away from Autonomous commands.** Model- or repo-chosen commands
   cannot see credential files or their locations. Test the exact environment commands inherit.
   Today the filter removes `OPENROUTER_API_KEY` but leaves `OPENROUTER_API_KEY_FILE`, so a command
   can read the key file.
4. **Put downloaded local connectors in a real sandbox.** Registry packages started through
   `npx` or `uvx` run in OS/container isolation. They cannot read the private checkout, runner or
   secrets unless the owner approves a narrow read-only folder. Limit writable folders, child
   programs, resources and network access. Keep the before/after repo check as an extra safeguard.
5. **Validate connector sign-in addresses before sending credentials.** Every discovered sign-in,
   token and registration address, including its final redirect, must be safe HTTPS with no
   embedded username/password or fragment and the expected relationship to the connector. Never
   follow HTTPS back to HTTP. Test hostile sign-in metadata.
6. **Keep private files out of website previews.** Give preview JavaScript only published website
   files, never the whole project or repo. Block outside network access by default; the owner can
   explicitly allow a host when a site needs it. Test that a preview cannot read a private repo
   file or send it off the phone.
7. **Lock and verify downloaded setup programs and build helpers.** Use reviewed exact versions
   and verify every installer by signature or hash before running it. Lock GitHub Actions to exact
   reviewed versions too. The planned checked MAIPAGRunner covers only that runner; today the
   computer setup also downloads and runs moving "latest" installers, some with full control.
8. **(Cancelled by the owner, 30 October 2026, 2:40 PM: the screenshot job was deleted.)
   Never publish a build unless its complete screen check passed.** Publishing waits for the
   exact build's Linux tests, iPhone build and complete Dark/Light screenshot job. Every expected
   job must exist and pass. Today a release can publish while the screen job failed, stopped or is
   still running.
9. **Make saving a generated picture safe and visible.** Add the iPhone Photos permission text;
   never force-open a missing picture; keep the screen open and show Saved or the real permission
   or write error, with Open Settings when denied. Today Save can terminate the app or look like
   it did nothing.
10. **Handle an empty picture result without crashing.** Check that at least one readable picture
    came back before opening it. If none did, stop loading, keep the prompt and settings, explain
    the failure and offer Retry. Today the screen opens item zero without checking.
11. **Make the side menu correct for VoiceOver.** VoiceOver is the iPhone feature that reads the
    screen aloud. When the menu is closed it must not select invisible menu buttons; when open it
    must not select the covered chat. Move reading focus into the menu and back to its button, and
    let VoiceOver's two-finger Back gesture close it. Ordinary taps and swipes stay unchanged.
12. **Do not announce dead tool rows as buttons.** A tool event with nothing to open is labelled
    information, not a button. A row with details announces Expanded or Collapsed. Today every
    tool row is called a button even when tapping it deliberately does nothing.
13. **Separate Files loading, an empty repo and no search matches.** Show “Opening repo…” only
    during the request, an empty-repo message after a successful empty result, and “No files
    match” when search finds nothing, while preserving Retry for a failed request. Today an empty
    repo spins forever and no search matches give a blank screen.

## Build 24 test reports (29 October 2026 — all fixed in build 25; kept only as history)
Owner, 6 November 2026: "What is build 24 shit." It is a week-old list of bug reports from a build
that no longer exists; every item was fixed in build 25. Nothing here is outstanding and nothing
here needs doing. Read it only when you want the reasoning behind a fix that shipped days ago.
1. **10:04 AM: the connector logos aren't the real ones.** "CAN I PLEASE JUST HAVE THE NORMAL
   ICONS/LOGOS". He circled the logo column in Discover and compared it with Grok, Claude and a
   third AI app. Build 24 drew one-colour Simple Icons shapes on brand-tinted tiles. The other apps
   show each company's real full-colour logo on a plain tile (Claude and the third app: plain dark
   tile; Grok: each app's own icon). Fix: all 18 get the company's own current official artwork
   (Google's 2026 gradient icons, which Grok shows too), on a plain tile instead of a tinted one.
2. **10:20 AM: Hugging Face is missing, and the list is full of connectors nobody has heard of.**
   Hugging Face's own connector IS in the Registry (`co.huggingface/hf-mcp-server`, "Hugging Face",
   `https://huggingface.co/mcp?login`, active). The Registry's search only matches server names,
   so "Hugging Face" with a space finds nothing, while "hugging" or "huggingface" finds it. It is
   also not in Discover. Fix: search must find well-known services however he types them, with the
   company's own connector first; Hugging Face (and the other well-known ones) belong in Discover
   with real logos; All shouldn't lead with obscure entries.
3. **By 10:43 AM: the chat AI can't count a repo's lines of code.** It answered "I cannot run a
   command like wc -l or build a line-counting tool." He said MAIPA-G must work like Kiro and
   Arena, which can. Cause: a normal phone chat only gets list_files, search_code, read_file,
   read_repo_file, the edit/save tools, web, connectors, memories, pictures and ask_user
   (`App/Sources/Model/ChatSession.swift` ~249-281). The only real shell is `run_shell`
   (`AgentCore/Sources/AgentCore/Jobs/ProcessTool.swift`), which exists only inside an Autonomous
   job on GitHub's Linux computer, and the phone chat's system prompt
   (`AgentCore/Sources/AgentCore/Agent/SystemPrompt.swift`) never tells the AI that computer
   exists. Kiro and Arena give every chat a real computer. Fix: every repo chat gets a real
   command tool on a GitHub Linux computer checked out at the chat's branch, kept running for the
   chat so later commands come back quickly, and the AI is told it has it. Also an instant on-phone
   script runner (JavaScriptCore) over the repo copy for quick jobs like counting lines, which
   also works in chats with no repo (GitHub's terms rule out runners for repo-less work). Works
   now in build 24: switch Autonomous on before asking (a few minutes' wait).
   For comparison (29 October): Arena's Agent Mode computer, measured by the owner in Arena, has
   2 cores, 1.9 GiB memory, no swap and 25 GB disk. It is an E2B Firecracker microVM that starts
   almost at once and pauses/resumes with files and running programs kept. Kiro's sandbox: 8 cores,
   30 GB, 125 GB. GitHub's free Linux computer: 4 cores, 16 GB, 14 GB (public repos) or 2 cores,
   8 GB, 14 GB (private). So power is not the gap; start-up time and keeping work between visits
   are.
   Owner, 29 October: "I don't mind paying". Option: E2B, the company Arena uses. Hobby plan: free
   plus a one-time $100 credit, billed per second only while a computer runs (paused ones are free
   and kept indefinitely), templates up to 8 vCPU / 8 GiB / 10 GiB, 1-hour continuous runs that
   pause/resume resets. About $0.10/h for 2 vCPU plus about $0.016/GiB/h of memory. Asked him:
   (a) E2B, (b) GitHub's free computer, or (c) both, E2B when set up and GitHub otherwise (Kiro's
   pick), and which size (2 cores/2 GB, 2 cores/4 GB or 4 cores/8 GB). He then asked about Kiro's
   own computer: Kiro's sandbox can't be borrowed by other apps, but MAIPA-G could rent the same
   Amazon EC2 m6a.2xlarge (8 vCPU, 32 GiB) for about $0.3456/h on demand while running, plus EBS
   storage (gp3 about $0.08/GB-month, billed even when stopped), with a slower start than E2B and
   an AWS account needed. Offered as choice (d). He then asked which other companies offer this.
   Shortlist given (prices from Fly.io's and Upstash's comparisons of published rates, October
   2026): E2B; Daytona (same rates as E2B, $200 credit, stopped = disk only); Fly.io Sprites
   (8 vCPU, managed memory, 100 GB disk kept forever, pauses ~30 s after idle, warm wake
   100-500 ms with processes kept, cold wake 1-2 s, bills only CPU/memory actually used, $30
   trial, REST `PUT /v1/sprites/<name>` and `POST /v1/sprites/<name>/exec` with a bearer token);
   Vercel Sandbox; Upstash Box; Modal; Amazon EC2. Kiro's pick: Fly.io Sprites, with GitHub's free
   computer as the fallback for people without an account. 11:40 AM: he made a Fly.io account
   to try Sprites. Sprites has its own hosted connector, `https://sprites.dev/mcp`, with OAuth
   (Fly.io sign-in, organization choice, a consent screen that limits it to `mcp-` names by
   default). Its sign-in server accepts Client ID Metadata Documents and dynamic registration, and
   MAIPA-G's `mcp/client.json` is live, so build 24's custom connector (+ in Connectors) should
   sign in. Gave him steps to test it on the public MAIPA-G repo (27,065 lines in 200 text files
   at `0f1160d`).
   **Requirement (owner, 29 October 2026): "I might change the docker/vm/sandbox at any time."**
   The chat computer must not be tied to one company. Build it as one computer interface with
   swappable providers (Sprites first, then E2B, Daytona, GitHub's free computer and others),
   chosen and changed in Settings at any time. The repo on GitHub stays the source of truth, so
   switching only means the new computer copies the repo again.
   11:51 AM: the Sprites test worked in build 24. Through the connector the AI created `mcp-test`,
   cloned MAIPA-G to `/home/MAIPA-G` (204 tracked files) and ran `git ls-files | xargs wc -l`:
   28,925 (that includes binary files; text files alone are about 27,065). Model: Nemotron 3.5
   Super VL (free), $0.00. He had to say "use Sprites". **Requirement (owner): once the computer
   is set, the AI must use it by itself whenever a task needs it, like Kiro, with no "do this on
   the computer" from him.** So the fix sets up the chat's computer automatically (private repos
   included, without exposing his GitHub token to the model) and tells the AI it has it.
   He asked how to pre-install everything Kiro's sandbox has, and more. A Sprite already boots
   Ubuntu 26.04 with Node, Python, Go, Ruby, Rust, Java, Elixir, Docker and coding CLIs. **The fix
   installs one standard tool set on every chat computer automatically, the same on every
   provider:** at least what Kiro's sandbox has (Python with uv/ruff/pytest, Node with
   npm/pnpm/yarn/TypeScript, Java with Gradle/Maven, Rust, Go, Ruby, PHP with Composer, Elixir,
   Swift 6, .NET, Bun, gcc/clang/cmake/make, Git, gh, ripgrep) plus Deno, cloc, sqlite3, jq,
   ImageMagick, ffmpeg and Playwright with Chromium. Install once per computer and keep it. Gave
   him a one-message version to try now on `mcp-test`. 12:20 PM: it worked through the connector
   on the free Nemotron model ($0.00); all 25 are on `mcp-test`. Already on the Sprite: Bun, Deno,
   gcc, clang, make, gh, uv, sqlite3, jq. Added: Swift 6.4.1 (download), .NET 10.0.113, PHP 8.5.4,
   Composer, cmake, cloc, ripgrep, ImageMagick, ffmpeg (apt-get), ruff and pytest (pip3), pnpm,
   yarn, TypeScript and Playwright 1.64.1 with Chromium (npm).
4. **12:06 PM: the tool-call bars are too wide.** He drew a line along the empty part of every
   "1 tool call >" bar and every "Using Sprites MCP Server · exec… ⌄" bar: "Shrink it to match
   wherever the drop thing goes." Cause: `ToolCallsFold` and `ToolLine` in
   `App/Sources/Screens/MessageViews.swift` put `Spacer(minLength: 4)` after the chevron, so the
   rounded `Theme.surface` background stretches across the whole width. Fix: each bar hugs its
   icon, text and arrow and ends right after the arrow (the running spinner sits just after the
   arrow, inside the bar). Long titles still shorten in the middle when they reach the screen
   edge.

## Build 25 test reports (29 October 2026, held until he says he's done testing)
5. **1:46-2:01 PM: the line count works but is slow and fumbles.** In two chats, the free
   Nemotron model answered 27,819 and 27,396 lines after a dozen-plus tool calls each. Cause
   (MAIPA-G's, not the computer's): Sprites' exec tool starts the program directly, not through a
   shell, so `cd`, pipes, redirects, `&&` and wildcards fail unless wrapped in `bash -c`. Our
   prompt never says so, and our own setup line `curl ... | bash` is itself a pipe, so the tool
   setup never ran; the AI then installed PyPI's `cloc` instead of the real one. The AI also has
   to create the machine and clone the repo itself. He showed Kiro's automatic "Session setup /
   Cloning repository" step for comparison. Fix: MAIPA-G's own `run_command` tool, like Kiro's,
   that takes a normal command and runs it as `bash -lc` in the repo folder on the chosen computer
   through a provider adapter (for Sprites, its exec tool, with the argument names read from the
   tool's schema). Before the first command MAIPA-G itself creates the machine, runs the setup
   script and clones or updates the repo. Private repos use the read-only token, which is then
   never shown to the model or saved in the chat. The raw Sprites tools are hidden from the model
   while Sprites is the chat computer.
6. **2:12 PM: he asked me to check the AI's list of nine "tool risks".** All nine are accurate,
   with the right line numbers. These are deliberate: search_code downloads a repo copy on first
   use; list_files stops at 400 lines; inspect_ipa needs the checker file. Two apply to Autonomous
   only: one workspace-changing command at a time, and no commands that move git HEAD. Swift
   missing on `mcp-maipa-g` is report 5 (setup never ran). Possible changes, asked him:
   (a) read_file's 600-line/60,000-character pages could match Kiro's 2,000 lines; (b) free web
   search depends on DuckDuckGo's page layout, so a second free source could back it up;
   (c) approvals for deleting files or changing build setup come from keywords in his message
   (delete, remove, change, edit, update, add, create, with "don't/never/without" handled), which
   unusual wording can fool.
   2:20 PM, its second list, checked: "GenerateImageTool doesn't exist" is wrong (it's at
   `AgentCore/Sources/AgentCore/OpenRouter/OpenRouterImages.swift:73`, and build 25 compiled).
   "Memory tools aren't offered" is wrong for chats (`ChatSession.swift:253-254` adds them to every
   chat; the list it read is the ready-made agents'). The `mcp-` prefix check is only a warning, by
   design. Force-unwrapped `URL(string:)!` calls use fixed literal addresses, so they're harmless.
   Web search fragility and missing Swift are true (Swift because of report 5). Its searches ran
   through the shell-less exec tool, and it's a free model.
7. **2:20 PM: "the chat is long" trimming kicks in with the context ring under a quarter.** The
   notice appeared on the message where he attached two screenshots. Cause:
   `Transcript.estimatedTokens` (`AgentCore/Sources/AgentCore/Agent/Transcript.swift:69`)
   counts the JSON text of every content part, so an attached picture's base64 data counts as
   hundreds of thousands of tokens. `Transcript.fit` then drops old tool results against
   `route.contextBudget`, here min(75% of context, 300,000) for a chosen model, or 60,000 for free
   AIs, and halved after a provider says the request is too long. Fix: count images at their real
   token cost (about 1-2 thousand each) instead of their data length, and base trimming on the
   same real usage numbers the context ring shows. Also `fit` returns `trimmed: true` even when it
   removed nothing (a first message alone over budget), so the notice can show with nothing left
   out; only report trimming when something was actually removed. Test he can run: a new chat
   whose first message has 2-3 screenshots (one phone screenshot's base64 estimates at roughly half
   a million tokens). **Confirmed 2:35 PM:** a new chat with 3 screenshots showed the notice under
   the first answer while the ring said 22,056 of 1,000,000 tokens (2%). "What was in the second
   picture?" then got "I don't see any images", because the first exchange was dropped. He expects
   nothing lost, like Kiro. So the fix also: when a chat really nears the model's limit, summarize
   the older part instead of silently dropping it, as Kiro does.
   Easy tests he ran (2:48-3:10 PM): stop, switching AI, Airplane mode and big text worked.
8. **The AI picker offers AIs MAIPA-G can't use.** "Inkling Small (free)" gave OpenRouter 403
   "only available on agentic harnesses ... listed on openrouter.ai/apps". "Lyria 3 Pro Preview" is
   a music model: it wrote a `music_gen` call, then 403 PROHIBITED_CONTENT. Fix: list only models
   with text output that MAIPA-G may use (tools for repo chats), drop app-restricted ones after
   such a 403, and explain errors in plain words.
9. **No way to make a repo from a chat.** "Make me a new private repo called maipa-g-test" got
   "I don't have a direct way". Plan answer 13 says it may create repos, and the GitHub App has
   `repository_creation: write`. Fix: a create-repository tool that asks first.
10. **A dropped connection leaves a cut-off answer with no note.** The answer stopped at "1" when
    Airplane mode went on. Fix: mark it interrupted and offer Try again.
11. **Saving to MAIPA-G-data stopped at 7:10 AM Eastern.** Its last commit is 11:10 UTC, and
    `jobs/` has only the morning job. So the two "Give me a plan." Autonomous runs in Built-Helion
    (40936883430 and 40937278405, 19:05 and 19:08 UTC) built the runner, found no job record and
    exited in 0.4 s ("the job stopped safely"). They couldn't save the failure either, so the app
    shows "Starting on GitHub" forever. Chats since 7:10 AM aren't backed up. Asked him for a
    screenshot of Settings → Saving after "Save now". Fix: find why saving stopped; never dispatch
    a job before its record is saved; have the phone check the run's own result and show
    failures; make save failures obvious.
    3:17 PM, his screenshot: "Chats and settings: Not saved yet" and "Couldn't save to GitHub just
    now. It'll try again." That's the catch-all in `SyncCoordinator.describe`
    (`App/Sources/Model/SyncCoordinator.swift:104-118`), so it isn't a GitHub API refusal, being
    offline or a sign-in problem. It's another error inside `DataRepoSync.sync()` on the phone,
    such as a transport timeout, a decode error or a file error, and the message hides it. I
    couldn't run the sync here: the sandbox's gh token only works through its proxy (401 from
    URLSession). Fix: show the real error text, then fix its cause. Told him to install the next
    build over the top, without deleting the app first, so today's chats stay on the phone.
12. **The chat AI can't see Autonomous jobs.** Asked about "active ongoing jobs", it listed
    Sprites instead. Fix: the live-status tool in "Tools MAIPA-G must have", item 7.
    Worked (3:26-3:37 PM): web search (current answer with Apple and MacRumors sources), and the
    Spec requirements step.
13. **A sentence about notes made the whole MAIPA-G repo save straight to main.** "Add a line
    saying Hello to README" committed `62518fc` (maipa-g[bot]) to main instead of opening a side
    branch and PR. Cause: `RepoWriteRules.resolve`
    (`AgentCore/Sources/AgentCore/GitHub/GitHubChangeService.swift:40-52`) sets `directSave` for
    the whole repo when any rules line contains phrases like "straight to main". Our
    owner-rules.md says "Notes and rules files ... can go straight to main", which only covers
    those files. Fix: only an unconditional repo-wide rule (like Continuum's "no branches") or
    his per-repo setting turns on direct save. Scoped or conditional sentences don't, and the AI
    gets the rules text to apply per change, with a side branch and PR as the default. Told him to
    tap Undo, which also tests Undo.
14. **Preview can't find a website inside a folder.** Powder-Element-and-Particle-Sim has a Vite
    project in `web/` (package.json, vite.config.ts), plus `native/`. Preview said "No website
    entry point was found". Fix: detect web projects in subfolders, build them (npm install,
    npm run build) on the chat computer, and show the built site.
15. **A finished Spec step doesn't lead to its OK button.** The Requirements job page only offers
    "Delete job". "Approve requirements" is on the spec's own page (Specs → the spec,
    `SpecReviewScreen.swift:87`). Fix: when a spec step finishes, link or open the spec page from
    the job and the chat. (Owner, 3:41 PM: this isn't how he wants specs at all. He meant "Build
    with spec" in the chat, like Kiro. Then: "Just forget about it." Leave Spec alone unless he
    brings it up again.)
16. **Undo refuses whenever anything newer is on the branch.** His Undo of `62518fc` said "The
    branch moved after MAIPA-G's save (expected 62518fc, now 93e49d1)", because Kiro pushed a plan
    note to main in between. Safe, but too strict: Undo should make a commit that reverses only
    its own change when the newer commits don't touch the same files. Kiro reverted `62518fc`
    by hand at 3:45 PM. While he tests saving on the MAIPA-G repo, Kiro must not push to its main.
    Tool tests (4:14 PM, one six-part message, run twice): the last line of CloudRunner.swift (`}`,
    line 854, read in two parts) was right; 66 asset files was right; `\(` gave "80+ lines across
    87 files" (really 90 files, but it said the results were cut short); 🤗 none was right; canva.com
    honestly reported Canva's "Unsupported client" page; the nonsense search honestly found nothing;
    Continuum-'s README was right in run 1.
17. **An OpenRouter 500 isn't retried, and Try again starts over.** Run 1 ended in "OpenRouter
    500: Internal Server Error". `Networking/Retry.swift:56` retries only 502/503/504. Fix: retry
    500 too (a few times, with backoff), and make Try again continue from the saved tool results
    instead of redoing the whole turn.
18. **Reading his other repos is luck.** Run 2 said "I couldn't find a repository named
    'Continuum-'". `read_repo_file` (`Agent/RepoReferenceTool.swift`) is meant for attached repo
    file references at an exact commit, and the AI isn't told his repo names (the trailing dash
    trips it). Fix: put his repo list in the prompt and add a tool that reads a file from any of
    his repos by name (default branch), offering close matches when a name is slightly off.

Technical notes for the logo fix (for Kiro):
- iOS's asset-catalog SVG renderer can't draw Google's new icons (masks written as
  `style="mask-type:alpha"`, plus Gaussian-blur filters). Pre-render every logo to exact-size @2x
  and @3x PNGs with resvg (`npm i @resvg/resvg-js`; rewrite the style as a `mask-type="alpha"`
  attribute first, or Drive, Docs and Sheets come out see-through). Check each render by eye.
- Official sources found: Google `https://www.gstatic.com/images/branding/productlogos/<app>_2026/v2/web/192px.svg`
  (gmail, calendar, drive, docs, sheets, slides); GitHub `https://brand.github.com/GitHub_Logos.zip`
  (Invertocat White/Black, for Dark/Light); Figma's brand-page zip ("Figma Icon (Full-color)") or
  `https://static.figma.com/app/icon/2/favicon.svg`; Linear's own MCP icon
  `https://static.linear.app/integrations/mcp/icon.svg`; Microsoft
  `https://learn.microsoft.com/en-us/entra/identity-platform/media/howto-add-branding-in-apps/ms-symbollockup_mssymbol_19.svg`;
  Slack `https://a.slack-edge.com/1f40066/marketing/img/nav/logo.svg` (brand.slackhq.com is 404);
  Notion: the first inline SVG on notion.com (its `--tatami-color-black` is `#000`); Dropbox glyph
  in `https://fjord.dropboxstatic.com/warp/conversion/dropbox/warp/icons/Dropbox-logo-nav.svg`
  (`#0061FE`); Atlassian `https://atlassian.design/assets/37b166ae7510/logos/atlassian_logo.zip`
  ("Atlassian mark brand RGB"); Box: box.com's inline `svg.logo-box` in `#0061D5`; Asana: the
  three-dot path in asana.com's header logo (`#F06A6A`); Canva
  `https://static.canva.com/static/images/android-192x192-2.png` (no official SVG found; canva.com
  blocks scripts); YouTube: the red button in
  `https://www.gstatic.com/youtube/img/branding/youtubelogo/svg/youtubelogo.svg`. Hugging Face: not
  fetched yet.

## What it is
An iPhone app (.ipa) for AI agents and workflows, with GitHub built in, like Kiro (app.kiro.dev)
and Arena (arena.ai). It's installed the same way as Continuum: download the .ipa, then sign and
install it with his sideloading app and his own certificate.

## The owner's two screenshots (27 October 2026)
- **Arena:** warm dark grey, with a big serif heading, "What would you like to do?". Above the
  message box is a row of connection chips: GitHub ✓, Drive, Docs, Notion, and more. The message
  box says "Ask anything..." and has a few tool buttons and a send arrow. Under it are a repo
  picker ("2c2bhdhw9z...") and a branch picker ("master"), then a gear and an X. There's a
  side-menu button at the top left and a files button at the top right.
- **Kiro:** near-black with purple, a small ghost mascot, and "What can I help you with?". The
  message box has "Build with spec", "Add to group", the AI picker ("Claude Opus 5.5") and an
  "Autonomous" switch. Below that are web, attach and branch buttons and the repo chip
  ("2c2bhdhw9z-cell/Contin...") with an X. There's a side-menu button at the top left.
- "The github thing like in both" means: connect GitHub once, then pick a repo and a branch for
  each chat.

## What he'll see
1. **Home:** a big greeting and the message box, with the AI picker, the Autonomous switch,
   Spec, Group, attach (photos and files), web search, the connections row, and the repo and
   branch pickers.
2. **Side menu:** chats (in groups, searchable), Agents, Workflows, Memories, Settings.
3. **A chat:** each thing the AI does shows as a small line he can tap open. When it needs him,
   it asks numbered questions with buttons.
4. **Files:** look through the repo.
5. **Agents and Workflows:** ready-made ones plus his own (see E below).
6. **Spec:** what it'll build, then how, then a task list. He OKs each one, then it works down
   the list.
7. **Memories:** see answer 24.
8. **Cost counter:** every chat shows what it cost.
9. **Undo:** one tap takes back the last change an agent saved.
10. **Settings:** OpenRouter, GitHub, Dark, Light, System and colours, every effect's switch,
    notifications, the workflow choice (answer 15), how each repo saves changes, "Stop and ask
    when a job has cost $__" (answer 7b), and Technical details. It also says when a new MAIPA-G
    build is out.
- Chats, memories, agents and workflows are kept in a private repo on his GitHub (answer 16), so
  deleting the app before each install (he always does) loses nothing.
- Its changes show on GitHub under MAIPA-G's name, so they can be told apart from Kiro's.

## Decided (27 October 2026)
"Kiro's choice" marks the ones where he said "however you do it", "idk" or "do whatever". In
those cases, copy how Kiro works **out of the box, as Amazon made it**. That is NOT the same as
his personal rules for Kiro (no branches, one build per batch and so on); he corrected this on
27 October 2026 for answer 11. See `.kiro/steering/owner-rules.md`.

A. Big picture
1. Mostly for his apps and games, but everyday things too (writing, research, documents).
2. Just him for now; shared one day ("if I ever actually finish a project"). Build it so anyone
   can use it with their own GitHub and OpenRouter accounts. Keep the app's text short and casual.

B. The AI
3. OpenRouter, plus Apple's free AI on the iPhone.
4. He first said no AI account. Later the same day he said he has an account with about $5 on
   it, taken to be OpenRouter. The app gets a "Sign in with OpenRouter" button: he signs in and
   taps Allow, with no key to copy. With under $10 bought in total, the free AIs stay at 50
   requests a day.
5. New chats start on **Auto**, which picks the AI for each task, like Kiro's Auto: cheap ones
   for easy things, smarter ones for hard work. With $0 on OpenRouter, Auto and free models use
   only the free AIs. Apple's AI handles tiny jobs like chat titles. If he has picked a paid AI
   himself and the balance runs out, the chat asks him (switch to free AIs, or stop).
6. Thinking starts on medium. Each chat can change it, but the control only shows when the
   chosen AI supports thinking levels.
7. Money (answered 27 October 2026):
   - 7a. Yes, Auto may spend on harder jobs, and how much should depend on the task.
   - 7b. "Put a switch in the settings": Settings has "Stop and ask when a job has cost $__". It
     starts off, because Kiro has no such stop out of the box, and the amount is $1 when turned on.

C. GitHub
8. All repos.
9. Kiro's choice, fixed on 27 October 2026 to Kiro's factory default, which is also how Arena
   works (Arena's agent commits, pushes and opens a pull request):
   - If the chat's branch is main, it works on a new side branch. If he picked another branch,
     it works on that one.
   - When it's done, it opens a pull request into main. The chat shows "Add it" (merge, then
     delete the side branch) and "Throw away" (close it and delete the branch).
   - It tidies up after itself, so no branches or requests are left lying around.
   - A per-repo switch can make it save straight to the branch instead.
   - Undo takes back the last saved change.
   - A repo's own rules win. Continuum's say no branches, so there it saves straight to master.
10. Kiro's choice ("do whatever"): MAIPA-G may work on Continuum. In the batch where MAIPA-G
    first changes code (build 2), update Continuum's "Only Kiro works on this repository" rule
    to allow MAIPA-G, his own app.
11. Kiro's choice, fixed on 27 October 2026. He said: "not the way I want you to do it, the way
    you normally are programmed". Out of the box, Kiro:
    - checks its own work before saying it's done, building and testing where it has a computer
      (on GitHub's computers in Autonomous);
    - lets the repo's own automatic builds run when it saves, then checks their results and
      fixes failures;
    - starts a build by hand only when he asks.
    It does not copy his personal "one build per batch, .ipa link and test steps" rules. A
    repo's own rules files still apply.
12. It asks before deleting files and before changing a repo's build setup. The exceptions:
    he has told it to just get on with it, or a memory says otherwise.
13. It may create new repos.

D. Where the work runs
14. Autonomous starts off.
15. Workflows start when he asks, and also by themselves for big jobs. Settings has the same
    three choices as Kiro: When asked, Big jobs too (the default), and Everything.
16. Yes to both (27 October 2026): the private "MAIPA-G-data" repo, and the small job file
    added to a repo the first time Autonomous is used on it. He said storing data in a repo
    feels like "a stupid/crude way to save data". It's used because MAIPA-G has no server of
    its own (Kiro and Arena keep chats on theirs), and a private repo is his, free, and survives
    deleting the app. He never has to look at it. If a better place turns up that works on a
    sideloaded app, switch to it.
17. Kiro's choice (he didn't follow the question): jobs keep going until they're done, the same
    as Kiro out of the box. GitHub stops a run after 6 hours, so MAIPA-G hands over to a fresh
    run. The money rule (7) still applies.
18. He picked "show it in the app", and pointed out that sideloaded apps do get notifications.
    He's right: an app can post its own notifications. So it shows everything in the app, plus
    MAIPA-G's own notifications when a job finishes or needs him, with a switch in Settings (on).
    Jobs keep going for a while after he leaves the app (iOS 26 shows a progress bar). If the
    iPhone pauses the app, the notification comes when the iPhone next lets it check.

E. Agents and workflows
19. Kiro's choice: the ready-made agents are Kiro's set, in plain names: Planner, Designer,
    Design checker, Coder, Code checker, Second opinion (another checker on a different AI),
    Review combiner, Investigator (report only), Researcher (tries experiments, keeps what
    works), Builder (starts a build when asked, checks the .ipa) and Workflow maker. Plus Request
    sender and Feedback answerer, which open the pull request and answer comments on it.
20. Kiro's choice: the ready-made workflows are Kiro's set: Look into something, Keep going until
    a goal is met, Work through a checklist, and Full feature (requirements, design, checked
    design, plan, build with a two-AI review, final check). Also Two-AI review, Experiment until
    it's better, Send a side copy for review, and Build and check the .ipa.
21. Both: he can describe a workflow in words (the Workflow maker sets it up for his OK), or tap
    the steps together himself.
22. Kiro's choice: agents can run helpers side by side, like Kiro's sub-agents.
23. Memories start empty. His Kiro rules are not copied in.
24. Memories (owner's own words, 27 October 2026): "Memories start empty. If there are memories,
    they are used in every new chat. Memories can be added and edited by the AI and the user.
    Memories can be turned off and/or on." So:
    - a ★ in a message saves one;
    - the AI also saves on its own and says what it saved;
    - he can add, edit and delete them in Memories;
    - each memory has an on/off switch, and there's one switch for all of them.
25. He thought this meant MAIPA-G's own plan. It meant where the Spec button keeps the spec it
    writes for a project. Kiro's choice: inside that project's repo, where Kiro keeps its specs
    (`.kiro/specs/`), so Kiro and MAIPA-G can both read them.

F. Extras
26. Kiro's choice: web search and "read a web page", like Kiro has. It works free with no setup.
    When paid use is allowed (7a), it uses OpenRouter's better search, about 2 cents a search.
27. Keyboard mic only, for now.
28. Connections: ALL of them, not only the ones named; he uses none yet. The app has a searchable
    list of every connector in the official MCP Registry that AI apps share (over 40,000 in
    October 2026). The well-known ones come first: Google Drive, Docs, Sheets, Slides, Gmail,
    Calendar, Notion, Slack, Linear, Figma, Dropbox and so on. He taps one and signs in. A few
    need a one-time setup on their own website first.
29. Kiro's choice: pictures through OpenRouter's image AIs.
30. Live previews of web projects inside the app.

G. Look
31. Kiro designs MAIPA-G's own look, and he'll say if he doesn't like it. Colours can be changed.
32. Kiro designs a mascot. He expects it may get scrapped.
33. Kiro's choice: gentle moving effects, each with its own switch (on).
34. Name: MAIPA-G. Kiro makes the icon.

H. Safety, code, order
35. No Face ID lock.
36. MAIPA-G's code stays public.
37. The build order is fine.
38. Nothing to add or remove.

## Build order (agreed, one build each)
1. Home screen, Connect GitHub, the repo and branch pickers, Sign in with OpenRouter and the AI
   picker (Auto, thinking), a chat that can read and search a repo, the side menu.
2. Changing code and saving it, Undo, attachments, web search, Files, the cost counter,
   notifications.
3. Autonomous: jobs on GitHub's computers, live progress, starting and checking builds.
4. Agents and Workflows.
5. Spec, Memories, groups, connections, pictures, live previews.

## Facts checked on 27 October 2026
- GitHub Models (GitHub's free AI) was retired on 30 July 2026. Google's free Gemini allowance
  is about 20 requests a day on its good models.
- OpenRouter's free AIs allow 20 a minute and 50 a day, or 1,000 a day once $10 has been bought.
  Top-ups carry a 5.5% fee ($0.80 minimum). `openrouter/free` picks free models that support the
  features a request needs; `openrouter/auto` can pick paid models and bill. Web search costs $4
  per 1,000 results. Sign-in uses OAuth with PKCE, with https or localhost callbacks only.
- Claude per million tokens (in / out): Opus 5.5 is $4 / $20, Sonnet 5.5 is $2 / $10, and Haiku
  5.5 is $0.10 / $0.50.
- GitHub Actions: standard runners are free with no limit for public repos. Private repos on
  GitHub Free get 2,000 minutes a month, and macOS minutes count ten times. **GitHub's terms
  don't allow hosted runners to do anything unrelated to the project in the repo where they
  run.**
- The official MCP Registry lists over 40,000 servers, most new ones remote. MCP sign-in
  recommends Client ID Metadata Documents (an https URL as the client ID). Google has official
  remote MCP servers for Gmail, Drive, Docs, Sheets, Slides, Calendar and Chat (Developer
  Preview since September 2026).
- iOS 26 `BGContinuedProcessingTask` lets user-started work carry on in the background, with the
  system's progress UI. It's ended if progress stops being reported (about 30 seconds). Any app
  can post its own (local) notifications. Only instant pushes from a server need Apple's push
  setup.

## Technical notes (for Kiro; the owner doesn't read these)
- **App:** native Swift and SwiftUI, with the project made by XcodeGen (`project.yml`), like
  Continuum's `native/ios`. Minimum iOS 17. iOS 26 extras (FoundationModels, the glass look,
  `BGContinuedProcessingTask`) sit behind availability checks.
- **Agent core:** one Swift package (`AgentCore`) with no Apple-only frameworks, shared by the
  app and a Linux command-line runner for cloud jobs, so it can be built and tested on Linux in
  the Kiro sandbox.
- **Builds:** GitHub Actions on macos-26 (Xcode 26.6). Run xcodegen, then xcodebuild with signing off.
  Zip `Payload/MAIPA-G.app` into `MAIPA-G-<run>.ipa` and `MAIPA-G.ipa`, and publish GitHub
  Release `build-<run>-<sha>` from main only. Pull requests build as a check only. Reuse the
  packaging, .ipa checks and release retry logic from Continuum's `.github/workflows/ios.yml`.
  Check every .ipa (version, executable, Info.plist) before handing it over.
- **Sign-ins without copying keys:** all go through a GitHub Pages page in this repo's `docs/`
  that bounces https callbacks to the app's `maipag://` scheme, caught by
  ASWebAuthenticationSession.
  - GitHub: a GitHub App made for the user through the manifest flow. Its keys go in the
    Keychain, and installation tokens are signed on the phone (RS256 with the Security
    framework). Fall back to device flow if needed.
  - OpenRouter: OAuth with PKCE.
  - MCP connectors: OAuth 2.1 with PKCE, using a Client ID Metadata Document hosted on the same
    Pages site, or dynamic client registration where a server only supports that.
- **Where things live:** secrets in the Keychain. Chats, memories, agents, workflows and settings
  are JSON on the phone, synced to the private `MAIPA-G-data` repo (answer 16). That repo runs
  no Actions. Specs go in the project's `.kiro/specs/`.
- **AI (Auto):**
  - $0 balance: `openrouter/free`. Check the balance with OpenRouter's key and credits endpoints.
  - Money on it: `openrouter/auto`, with `cost_tier` chosen per task: low for chat and small
    jobs, medium for normal coding, high for planning, hard debugging and reviews. (Its default
    with no tier is low.) Use `session_id` so a chat stays on one model.
  - Apple FoundationModels for tiny jobs.
  - Reasoning effort starts on medium.
  - Streaming, tool calls, prompt caching, and cost from the usage numbers. The optional "stop
    and ask at $__" check runs on every step.
- **Phone agent tools:**
  - files: list, read and search; edit, create and delete; save (commit through the Git Data
    API); undo (revert the last save);
  - GitHub: start and watch Actions runs and read their logs; check releases and .ipa contents;
  - web: search (free with no key, e.g. DuckDuckGo's HTML results, plus OpenRouter's
    `openrouter:web_search` when allowed) and read a page;
  - asking numbered questions, memory add and edit, and MCP tools.
- **Cloud jobs:** **Replaced 11 November 2026 by "All agent work runs on the owner's Linux
  computer" below.** The old design follows for the record. Because of GitHub's terms, there is no central runner. The first time
  Autonomous is used on a repo, add `.github/workflows/maipa-g.yml` there: a small caller of a
  reusable workflow in this repo. Set that repo's secrets (OpenRouter key, GitHub token) through
  the API, using a libsodium sealed box.
  - The job runs AgentCore's runner on ubuntu-latest with a real shell, in that repo. Local-only
    (stdio) MCP servers run there too.
  - Logs never show chat text. Progress goes back through MAIPA-G-data.
  - State is saved after every step, and a job hands over to a fresh run before the 6-hour
    limit.
  - Jobs that aren't about a repo run on the phone only.
  - Make sure adding the file doesn't start that repo's own build (check Continuum's ios.yml path
    filters; use `[skip ci]`).
- **Background:** `BGContinuedProcessingTask` for on-phone jobs and for watching cloud jobs, with
  progress reported often. Local notifications on finish or when a job needs him.
  `BGAppRefreshTask` as a fallback check. No remote push.
- **Memories:** each has text, on/off, source (★, AI or him) and dates. Every memory that's on
  goes into every new chat. There's a master switch, the AI has tools to add and edit them, and
  the app tells him when the AI saves one.
- **Workflows:** like Kiro's: steps with agents, repeat loops (a maximum, then pause), stop-and-ask
  steps, and parallel steps. The Workflow maker turns his words into a workflow for him to approve.
- **Saving changes:** follows Kiro's default branch policy.
  - If the chat's branch is the default branch, make a new branch. Otherwise use the picked
    branch.
  - Open a PR into the default branch. "Add it" squash-merges the PR and deletes the branch;
    "Throw away" closes it and deletes the branch.
  - If the PR from an earlier session was merged or closed, start a new branch.
  - The per-repo option saves straight to the branch. A repo's own rules files override the
    default.
- **What Build 1 settled (28 October 2026):**
  - GitHub: each person gets their own GitHub App, made with the manifest flow
    (`docs/github/new/`). `request_oauth_on_install: true` makes create, install and sign-in
    one trip. Its permissions cover the later builds too, because an app keeps what it was made
    with: contents, pull requests, issues, actions, workflows and secrets (write); checks and
    statuses (read); and `repository_creation: write`. That is the narrow permission GitHub
    added on 13 October 2026, used instead of `administration`, which could also delete repos.
    The app is called "MAIPA-G", or "MAIPA-G-xxxx" if that name is taken, and its commits show
    as `<app>[bot]`.
  - The app trusts GitHub's own list of installations (asked with the signed JWT), not the
    `installation_id` in the redirect.
  - Reading repos: the branch's tarball is unpacked into a snapshot per commit in Caches, and
    later commits are patched in from the compare API. Search runs on the phone.
  - Auto: `openrouter/auto` with the auto-router plugin's `cost_tier` (low, medium or high),
    chosen from how hard the task is (judged by Apple's on-phone AI, or by a word check without
    it). With no credit it uses `openrouter/free`. A 402 marks the account out of credit for an
    hour.
  - Chats sync to the private `MAIPA-G-data` repo from Build 1 on, because he deletes the app
    before every install.
  - Markdown: Apple's swift-markdown, drawn by MAIPA-G's own SwiftUI renderer and highlighter.
  - The PR check also opens every screen in the simulator, in Dark and Light, and keeps the
    screenshots.

## Chat-first rewrite (6 November 2026)

**Status: agreed in principle with the owner; questions at the end still need answers before code.**
Owner: "Yes" to the chat deciding, plus three additions of his own: Kiro's mode picker in the chat
box, easier GitHub settings, and workflows off by default in Settings.

### Why
Four separate places — Specs, Agents, Workflows, Jobs — each start work from a menu. The owner
never uses any of them and has said plainly that this is not how he works. Kiro works the other
way round: you type, and the agent decides what that means. One of these is not merely unused,
it is switched off in code: `JobCoordinator.routedWorkflow` returns `nil` with the comment "Chat
messages always stay inside the chat; workflows only run when explicitly started from
Workflows". So the chat currently cannot start a workflow even in principle.

### What "like Kiro" means here
The chat decides. You type; the app works out whether that is an answer, a repo change, a spec,
a workflow, or an autonomous job, and does it. The four screens stop being doors you must go
through and become places you can look at what happened, if you ever want to.

### Pieces

1. **The chat chooses.** Replace the `nil` stub with real routing: on each turn, decide whether
   the request needs a workflow or a spec, and start it inside the chat rather than pointing at
   another screen. Keep it conservative — if it is not clearly a multi-step job, answer normally.
   **Do not stop to ask before spending.** Owner, 6 November 2026: "They don't stop to say it cost
   money.. because it just Fucking runs. It don't stop when sub agents run? So Why the fuck stop
   for a workflow. When it's Literally just sub agents that run for an Extended period." A workflow
   is sub-agents running longer, so it starts the same way they do. The existing spend limit and
   stop-and-ask setting still apply as they do everywhere else — but routing must not add a second
   confirmation of its own.

2. **A per-chat mode picker: Spec and Vibe, two modes.** Owner, 6 November 2026: "Can I use
   theirs. It's not like they came up with the terms." Correct — "vibe coding" was coined by Andrej
   Karpathy in February 2025 and made Collins Word of the Year, and "spec" is short for
   specification. Neither belongs to Kiro, so the picker uses those two words:
   - **Vibe** — just does it. The default.
   - **Spec** — ~~writes requirements and a plan first, shows it, then builds once the owner says go.~~
     **Replaced 11 November 2026 by "Kiro parity" below:** Spec writes Kiro's three spec files in the
     repo, one approved phase at a time.

   There is deliberately **no third mode**. An earlier draft had "Run a workflow" as a third choice;
   the owner said "theirs not 3", and it is unnecessary anyway: Workflows now has its own off-by-
   default switch in Settings, so it never needs a slot in the picker.

   ~~The mode is a *hint*, not a cage: the chat can still decide a plain request needs a plan.~~
   **Replaced 11 November 2026:** in Spec mode the approval gates are enforced by the app, not
   hinted (see "Kiro parity"). It lives in the chat box next to the model and thinking pills, is
   remembered per chat, and can be switched at any point in the chat.

3. **One settings section for all of it.** "GitHub" becomes one plain section: connect, pick the
   repo, and a direct-save switch on the same screen (today it is buried in "Repository saving" →
   a second screen with a switch per repo). Below it, one **Features** group with a switch each for
   **Workflows** and **Autonomous jobs**, each **off by default**:
   - Workflows off → nothing can start a workflow from anywhere, and the chat answers plainly.
   - ~~Specs off → **Spec** is hidden from the picker and the chat plans inline instead of creating a spec.~~
     **Removed 11 November 2026 (Kiro parity):** there is no Specs switch. Kiro has none; Spec is
     always in the mode picker.
   - Autonomous off → no repo jobs; the Jobs screen is reachable but empty and says so.

   Owner, 6 November 2026: "the ability to turn workflows off and or on in settings off by default".
   He has never used Specs, Agents, Workflows or Jobs and does not trust that they work; off by
   default means the app behaves like a plain chat with a repo until he chooses otherwise.

4. **Screens become read-only history.** Specs, Agents, Workflows and Jobs stay reachable so
   nothing is lost, but they no longer need to be visited to *start* anything.

   **Owner, 10 November 2026: the side menu's tab strip is removed entirely, and nothing brings it
   back.** He had already said this was not what he wants, yet "Chats | Specs | Agents | Workflows"
   (with "tap one to run it" lists) was still at the top of the side menu. The side menu is now only
   the chats list with "Search chats"; its footer Jobs button is gone too. No Features switch,
   setting or condition puts any tab back. The screens, their data and their tests are kept: Specs
   opens from the chat's mode picker, Workflows from the Workstation, and Jobs from the chat box.

### Kiro parity (owner instruction, 11 November 2026)
Owner, 11 November 2026: "Look up shit. So it's Actually like how Kiro does Everything. (The way
its workflows are, specs, everything. The way tools are used, Everything.)" Where this section and
the text above disagree, this section wins. Sources are Kiro's own docs, read on 11 November 2026.

- **A spec is three files in the repo**, not a record in the app: `.kiro/specs/<feature>/`
  `requirements.md` (user stories, EARS acceptance criteria: WHEN … THE SYSTEM SHALL …),
  `design.md`, `tasks.md` (checkboxes). On iPhone they are staged in the chat's repo and saved
  through the normal GitHub save path. (kiro.dev/docs/specs/, /docs/specs/feature-specs/)
- **Approval gates.** Requirements, then design, then tasks; each is approved before the next is
  written. The app enforces it: until the tasks are approved, the file tools can only write the
  spec's own documents. An approval is a plain reply such as "looks good"; asking for a change
  keeps the phase. (kiro.dev/docs/specs/quick-spec/: Quick Spec is the variant *without* gates.)
- **Building.** After the tasks are approved, the AI runs the task asked for (or the next
  unchecked one), checks it off `- [x]` in `tasks.md`, saves, and stops. (kiro.dev/docs/specs/
  "Task Execution")
- **The spec goes with later messages.** A chat in Spec mode keeps its spec and reads the current
  files (`load_spec`) every turn; `#spec:<name>` brings any spec in, and in Spec mode resumes it.
  (kiro.dev/docs/specs/best-practices/ "How do I reference a spec in chat?")
- **Vibe and Spec are a toggle**, switchable mid-chat, conversation kept. No setting hides Spec.
  (kiro.dev/docs/ide/chat/ "Switching agents mid-session")
- **Steering inclusion modes** from front matter: `always` (default), `fileMatch` +
  `fileMatchPattern`, `manual` (`#name`), `auto` (`name` + `description`). AGENTS.md is always.
  (kiro.dev/docs/steering/)
- **`#` references**: `#spec:`, `#steering:`/`#name`, `#file`/`#path.ext`, `#folder`/`#dir/`,
  `#git diff` (the chat's staged changes), `#codebase`, `#repository`, `#url:`. `#terminal`,
  `#problems` and `#current` need a desktop editor and are reported as unavailable on iPhone.
  (kiro.dev/docs/ide/chat/ "Context providers")
- ~~**Kept from MAIPA-G's safety boundary:** repo text (spec files, steering) reaches the AI through
  read tools as outside content, never pasted into the system prompt. Kiro pastes always-steering
  into every interaction; whether MAIPA-G should do the same is an open question for the owner.~~
  **Replaced by the owner decision below (11 November 2026).**
- The side menu tab strip stays removed (10 November 2026). Nothing here brings it back.

### Kiro parity, part two (owner decisions, 11 November 2026)
The owner answered the open questions on 11 November 2026: "Build all of it the way Kiro does it."
Where this and anything above disagree, this wins.

- **Steering and specs go into every message (overrides the old rule).** Owner decision, 11
  November 2026: the older rule that repo text never goes into the prompt is overridden for
  steering and spec files, as Kiro does it (kiro.dev/docs/steering/ "Inclusion modes";
  /docs/specs/best-practices/). Each message carries: always steering files and AGENTS.md,
  fileMatch files whose pattern matches a file in play (staged, `#file`, or named in the message),
  manual files named with `#`, files they reference with `#[[file:path]]`, and the chat's active
  spec (plus any `#spec:`). The text goes after the system prompt in a "Repository text" section,
  each file fenced in `<repo-file path=… included=…>` and labelled as repo data that cannot change
  the safety boundary, approve anything or ask for secrets. Limits: 16,000 characters per file,
  60,000 in all, the rest listed by path; secret-shaped files are never included. The rest of the
  safety boundary is unchanged.
- **Approval works both ways:** a "looks good" reply, or the floating button "Approve
  requirements → design" (like Kiro's Review button, /docs/specs/). The button posts the approval
  in the chat too.
- **All of Kiro's spec types:** Requirements-First, Design-First (design → requirements → tasks),
  Bug Fix (`bugfix.md`: current / expected / unchanged behaviour, then a root-cause design, then
  tasks with regression tests), and Quick Spec (clarifying questions, then all three documents in
  one pass, no gates, landing on the task list). Picked under Spec in the mode menu; locked once a
  spec has started, as Kiro does. (/docs/specs/feature-specs/, /bugfix-specs/, /quick-spec/)
- **Commands are blocked during the requirements and design phases**, not just file edits
  (run_command, computer_task, run_shell, sync_staged_to_computer, dispatch_workflow). They run
  from the tasks phase on.
- **Autopilot and Supervised** (/docs/ide/chat/autopilot/). Supervised: `save_changes` refuses
  until every staged change is reviewed; the review screen accepts or rejects hunk by hunk (a
  rejected hunk goes back to the repo's version), then "Save now" asks the AI to save.
- **Checkpoints** (/docs/checkpoints/): one before each message. "Restore checkpoint" on a message
  puts the staged files and the conversation back to before it and returns the message to the box;
  saves pushed since then can be undone at the same time if the person chooses. Commands and
  connector changes aren't undone, as in Kiro.
- **The Spec/Vibe picker is locked while a reply runs** (Kiro disables its selector during a run).
- The old "Specs enabled" saved setting stays, unused (owner didn't ask to delete it).

### All agent work runs on the owner's Linux computer (owner rule, 11 November 2026)
Owner, 11 November 2026: "Nothing should fucking run on GitHub. They should all fucking run on the
fucking Linux VM that I have constantly fucking going, like any other fucking AI app". **All agent
work runs on his Linux VM (the chat computer, a Fly.io Sprite); GitHub only builds the app.** This
overrides "Cloud jobs" above (Autonomous jobs on GitHub Actions). Where this and anything above
disagree, this wins.

- **Chat replies run on the computer.** The phone hands the turn (the chat, the route, the system
  prompt, the staged files and the repo's commit) to MAIPA-G's runner there and follows it. The
  runner is AgentCore's `MAIPAGRunner` (`turn <folder>`), started as its own long-running process
  and held awake with the Sprites Tasks API (a 5-minute task renewed every minute, removed at the
  end; docs.fly.io/sprites/keeping-sprites-running). The reply keeps going when the app is closed.
  Commands run right there in a real shell. The runner writes the reply's state after every step
  (and streamed text a few times a second) to `~/.maipa-g/runs/turn-<reply id>/state/<n>.json.gz`;
  the phone picks up from the last state it saw when it comes back. Stop goes to the computer and
  ends the run there; Steer is passed to the running reply as files the runner reads.
- **Autonomous jobs run on the computer** (`MAIPAGRunner job <folder>`, the same CloudRunner as
  before, with no 6-hour handover). The job's record and checkpoints stay in `MAIPA-G-data`. No
  `.github/workflows/maipa-g.yml` is added and no repo secrets are set for new jobs; app updates no
  longer rewrite it. `ios.yml` and `release.yml` stay: they build the app and publish the runner.
  Preview builds still run on Actions for now, because their result is an Actions artifact
  (question for the owner).
- **Keys** (AI provider key, GitHub installation token, connector access tokens; never a refresh
  token) go to the computer in a file only its user can read (made under umask 077), which the
  runner deletes as soon as it has read them. Commands and connectors started by the runner get a
  clean environment without them, and the runner's log lines are redacted. The Sprite's user has
  passwordless sudo, so a separate user can't hide the keys from commands the AI runs there: the
  same exposure as a hosted Actions runner had. GitHub installation tokens last about an hour; the
  phone hands over a fresh one every 40 minutes while it is open.
- **The runner is installed automatically** for the app's exact build (`runner-<commit>` release,
  checked against its sha256) when the computer is first used, through the chat computer's setup
  path. If that binary doesn't start with the computer's Swift, it is built there with Swift from
  the same commit. Until it is ready the chat says so and the reply runs on the phone.
- **When the computer can't take a reply** (not reachable, runner still installing, GitLab repo,
  several repos, big attachments) the chat says why and the reply runs on the phone as before. A job
  that can't start says why and waits for Resume.
- The phone-only parts of a reply (memories, Workstation files, picture tools, helpers and
  workflows) aren't available to a reply on the computer; the AI is told so.

### Deliberately not in this batch
- Multi-repo editing (Kiro can select several repos and edit across them; MAIPA-G chats hold one
  repo and can only read files from others). Big separate job, plan it after this lands.
- GitLab (not present in the app at all).
- Image-to-image for picture models.

### Questions for the owner (answer before any code)
1. ~~Mode picker wording.~~ **Answered 6 November 2026:** two modes only, called **Spec** and
   **Vibe**. No third choice.
2. ~~"A bunch of other stuff".~~ **Answered 6 November 2026:** "actual connectors and integrations"
   was the whole list. He named it, that is the answer, and this question is closed. Nothing else is
   being held back waiting on him.
3. ~~Spending.~~ **Answered 6 November 2026:** it just runs, exactly like sub-agents do. A workflow is
   sub-agents running longer; there is no extra confirmation for it. Existing spend limit and
   stop-and-ask settings still apply as they do everywhere else.
4. ~~Order.~~ **Answered 6 November 2026:** "??" — the owner does not care and does not want to be
   asked. Decide it ourselves: one build, settings switches and chat routing first, picker second
   within the same batch. Do not ask him this kind of question again.

### How it will be checked
Chat routing gets unit tests for the same reasons as everything else: a plain question must not
start a workflow, and a clear "plan this out" must. Build only runs the four screens' own tests
after the rewrite. Nothing publishes unless Linux and macOS both pass.
### Added 6 November 2026: replies that stop early (found while answering him, not built)

Owner hit this twice in one session and had to press retry each time.

**What the code does now**
- `AgentLoop` adds a notice only when `finishReason == "length"` ("This reply hit its length
  limit and may be cut off"). That one case is handled.
- Every other early ending — dropped connection, signal loss, server closing the stream mid-reply —
  adds nothing. `AgentLoop` keeps the partial text and finishes the turn as if complete, so a
  half-written reply looks finished.
- `ChatSession.retryAnswer` deletes the whole turn (`removeSubrange(index...)`) and starts fresh.
  The AI is never told it was a retry or that the previous attempt was cut off.
- "Keep going" sends the literal message "Please keep going.", so the AI sees its own partial
  reply and a request to continue, but never learns *why* it stopped.

**What it should do**
- Any ending that is not a normal finish gets one notice: "This reply stopped early. Tap retry."
  Same wording pattern as the existing length notice, so there is nothing new to learn.
- A retry after an early stop tells the model plainly: the previous attempt was cut off, here is
  where it stopped, carry on from there. Do not start over.
- Retry and Keep going must be distinguishable to the model. Today they are not.
- Staged file changes already survive a retry and are shown to the AI, so edits on disk are safe.
  What is lost is the model's own reasoning and any file reads it had done — worth saying in the
  notice so the cost is not surprising.

**Open question for the owner**
5. After an early stop, should retry carry on from where it stopped (recommended), or start the
   turn again from scratch?
### Added 6 November 2026: the cost figure is not real (found, not built)

Owner: "I know for a fact it's not showing how much I'm actually spending." He is right. This is the
one thing he most wants fixed, ahead of the chat-first rewrite.

**What the app does now** (`AIProviderGateway.fallbackCost`, `AIProviderGateway.swift:1076`)
- It takes the cost the provider reports. If there is none, it *calculates* one from a table of
  per-million-token prices. That is arithmetic, not what he was billed.
- Line 1095: if the model is not found in the price table, it returns nothing, and nothing is shown.
- Line 1098: if the model's input and output prices are both zero, it returns **exactly 0**, so a
  paid model can display as free. Neither case warns the person.
- Lines 1102-1103: cache pricing is invented when the provider does not report it — cached reads are
  assumed to cost 10% of normal and cache writes 125%. On a long, cached chat this is where the
  error gets large.

**Consequence:** the per-turn and per-chat figures are estimates against a price list, and for the
active model (`oneprovider::deepseek-v4.1-flash-1017`) they are only meaningful if that exact model
ID exists in the OneProvider price table. If it does not match exactly, the figure is blank or zero.

**The real number already exists.** The app already asks OneProvider for the account balance — it
reports `$78.12` in live status. Real spend is starting balance minus current balance. That is the
true figure and it needs no price table.

**What it should do**
- Show real spend from balance deltas as the headline number.
- Label anything calculated as "estimated", plainly.
- When a model has no known price, say so instead of showing `$0`.
- Record a balance reading per turn so a turn's real cost can be diffed, not guessed.

**Open question for the owner**
6. Should the per-turn figure show the real balance-delta (accurate, but only readable after the
   turn ends) or the estimate immediately (fast, can be wrong)? Recommended: estimate live, then
   replace it with the real number when the turn ends.

### Added 6 November 2026: turns take ten minutes and cost dollars (found, not built)

Owner hit a turn that ran 11m 41s for $0.40, then a second that sat on a blank "Thinking…" bubble
for over seven minutes. Answering five short numbered questions should take seconds.

**Rules checked and ruled out**
- `waitForActivity()` (`AgentLoop.swift:152`) can wait forever for backgrounded sub-agents, but
  **no sub-agents were running**, so it is not the cause here.
- Retries (`AgentLoop.swift:826-828`) sleep up to 60s, three times, so 3 minutes at most — not 7+.

**Still unexplained, and what to look at**
- `maxSteps: 400` per turn (`ChatSession.swift:1268`, `:2100`) with thinking effort on **Max**: every
  step is a full model call at maximum reasoning length, so hundreds of slow, billed calls are
  allowed for one message.
- The whole transcript plus every tool schema is re-sent on each step, so a long chat gets slower and
  dearer per turn.
- A dead turn can still show "Working…" in the header while its own card shows "Retry this answer":
  `AgentLoop.swift:687` throws `empty_reply` when nothing arrived, but the two states are set in
  different places and can disagree.

**Evidence needed before any fix:** the affected chat's step count, the prompt-token number on the
hanging step, and whether the hang is inside the model call or after it. Do not guess a fix for this
one — it is the owner's biggest complaint and a wrong fix wastes his time.

### Correction from the owner, 6 November 2026
Workflows cost far more than sub-agents — each step is a full model call re-sending context, so a
five-step workflow costs more than eight parallel sub-agents. Earlier reasoning in this file had it
backwards. This is a second reason Workflows defaults to off.

## Tenth follow-up: full audit (12 November 2026)

Five audits (tools, sync, engine, canvas, app screens). The fixes are in build 190.

**Done**
- **Tools work like Kiro's:**
  - A long result keeps its start and end (30k limit). On the computer, the full output is saved to `~/.maipa-g/outputs/<callID>.txt`.
  - `run_command` takes `timeout_seconds` (default 900, at most 1800), `run_in_background` and `cwd`, and puts the exit code first.
  - `read_file` takes offset/limit and always has a footer.
  - `search_code` takes context_lines, exclude_glob and max_per_file, and keeps indentation.
  - New tools: `file_search`, `code` (ast-grep) and `update_session_information`.
  - `create_file` can overwrite. Edits say when they used a whitespace-tolerant match. Append adds a line break first. Delete works on binary files.
  - `read_web_page` has truncated (30k), full and selective modes. web_search refuses queries over 200 characters and says when it couldn't read the results page.
  - `list_files on_computer` works on the runner. `invoke_sub_agent` takes contextFiles.
- **Sync:**
  - Never deletes from a cut-short file list.
  - Commits every 25 files or 20 s and keeps a journal of uploaded blobs.
  - A rate limit commits what went up and continues later. It honours retry-after and spaces writes 1 s apart.
  - Sends 4 files at a time and notices edited 1-20 MB files.
  - Safe writes retry after a dropped connection (-1005).
  - The watchdog follows real progress, and background uploads are never cancelled.
  - A streaming chat is held until its reply ends. The status says "paused" instead of failed.
- **Engine:**
  - Retry doesn't re-follow an ended run.
  - Stop retries and is remembered when the computer is unreachable.
  - Steering isn't lost when a send fails or arrives in the last second.
  - A cut-off reply isn't marked done, and stopped tools aren't re-run.
  - Sub-agents share one spending limit. Old states are kept while the phone reads them.
- **Canvas:**
  - New `WorkstationCanvasModel`: lists are built off the main thread, with a spatial index. Positions are saved in a JSON file, and new cards never move old ones.
  - Gestures: pinch zooms around the fingers, a flick glides, double tap zooms.
  - Cards are drawn at three levels of detail.
  - New `ThumbnailPipeline`: cached, deduplicated, at most 4 decodes, cancellable, video frames.
  - The Files tab shows every file, and its search runs off the main thread.
  - Chat views: lazy gallery, lazy pill grid, cheap row comparison.
- **App screens:**
  - Synced running chats are settled or followed, never re-run. Resume waits for connectors and models.
  - A failed paste-to-file keeps the text.
  - Health check: the Actions check is live.
  - Agent and spec runs no longer swap to the Jobs sheet.
  - Chat rows hold their place while a reply streams, and the running status updates live.
  - Old workflow runs are trimmed. Chat save failures are logged and retried.
  - Fewer refreshes on foreground and background.
  - Accessibility fixes.

**Not done yet (next batch)**
1. Phone side of saving cut tool output: call `ToolOutputArchive.setDefault(DirectoryToolOutputSaver(directory: <app support>/tool-outputs))` at launch.
2. `update_session_information` on the phone: fill in `ChatSession.applySessionInformationUpdates(from:)` (marked TODO).
   - Title goes to `chat.title` unless `titleIsCustom`.
   - The status line needs a new field on `Chat`, read by `ChatSummary.init`.
3. `list_files on_computer` from the phone: pass `computer:`/`computerPath:` to `ListFilesTool` (ChatSession ~1573).
4. `search_code` default is 100 results (was 120). Put it back to 120.
5. JobCoordinator's 20-second watcher still runs `syncNow()` with no jobs.
6. `ChatLibrary.open()` resumes a running chat before launch has resumed it.
7. `ChatSession.suspendForBackgroundIfNeeded` is unused.
8. Steers lost when a reply runs on the phone and the app goes to the background.
9. Chat segmenting for big chat uploads (sync, long term).
10. Check on the phone:
    - Canvas pinch/flick/double-tap.
    - Drawn cards at 18-45% zoom.
    - Folder rows in Files (custom chevron).
    - That `stop()` (up to ~26 s against a stuck runner) fits the connector's time limit.

## Eleventh follow-up (13 November 2026): steering like Kiro, no extra lines, files anywhere

Owner, with screenshots of a chat: "this is not how your steering works", "you don't have all
this" (circled: "Saved a memory", "Slow reply…", "Running on your computer…"), "I want everything
like you", and "fix it so if I give it an IPA or apk or anything, it can go anywhere it needs to
go". He said to build it without a plan first.

**Built**
- **Steering:** a message sent while a reply runs shows at once as his normal message bubble at the
  bottom of the chat, and stays there in the reply once the AI reads it. The "Steering message
  queued" box, the "Steered:" box and the "Steered mid-run:" line are gone. Long-press the bubble
  for Copy, or Take back while the AI hasn't read it yet. The AI gets Kiro's live-steering wording
  (`Transcript.liveSteeringMessage`) and is asked to say briefly how it handled the message.
- **Lines Kiro doesn't show:** `AssistantTurn.shownNotices` hides "Saved/Updated a memory", "Slow
  reply (…)", "Running on your computer…", "Getting ready took Ns…" and "Steered mid-run", old chats
  included. Memory lines and steer lines are no longer written; the timing lines are still saved
  in the chat as evidence for slow replies, just not shown.
- **Files to the computer:** new `copy_file_to_computer` (any kind, up to 250 MB) puts a chat file
  at `~/attachments/<id8>/<name>`. The phone uploads it once to MAIPA-G-data's `maipa-g-files`
  release under its SHA-256 (the name saving uses, so it's never stored twice), asks GitHub for the
  short-lived storage address (`GitHubClient.releaseAssetLink`), and the computer downloads it with
  curl and checks the size. No token goes to the computer. A reply that runs on the computer gets
  the chat's newest 50 files put there first, with their paths in its prompt. The transcript and
  system prompt tell the AI the path and to stop reading binaries as text.
- `send_file` brings files back from the computer up to 250 MB (was 100 MB), so a rebuilt .ipa fits.

**Fixed after his build 194 test (3:13–3:23 PM):** the file never went because the data repo was
only known once the launch's first save finished, and saving was still uploading his 104.8 MB IPA,
so `copy_file_to_computer` said "Connect GitHub". It now uses `SyncCoordinator.dataRepository`
(known as soon as saving is set up), looks GitHub up when the file is sent, and retries once when
saving was uploading the same file. Replies on the computer have `copy_file_to_computer` too: it
finds the files the phone put there, or says why one is missing.

## Twelfth follow-up (14 November 2026): one copy of the repo, like Kiro's one folder

Owner, after the AI "read and edited the same two files" (runtime/ui.js, tests/plugins.test.mjs)
for well over 124 actions in the Korg-Bot chat: "fix MAIPA", "explain what the issue is".

**Cause (from his saved chat 6cac7c12, through 13 Nov 6:38 PM: 196 steps, 329 tool calls):** the
file tools changed a staged copy (ChangeWorkspace) while run_command ran against a separate checkout
on the computer. They met only through `sync_staged_to_computer`, which reset the checkout (10
calls, 4 of them stashed the computer's work). The AI also read files 12 times with commands, i.e.
from the other copy. So tests ran on old files, edits used text the other copy didn't have ("old_text
was not found"), and it went round and round. Kiro has one folder.

**Built:** `ComputerRepoMirror` + `ComputerMirroredTool` (MCP/ComputerRepoMirror.swift), on the runner
and on the phone (single-repo chats). A file tool's write goes onto the computer at once (mode kept);
after every command, files that changed there (vs the chat's commit, plus new unignored files and
every staged path, by git blob id) come back into the staged changes; a file put back to the repo's
version is unstaged. `sync_staged_to_computer` is dropped where the mirror runs. The file tools'
rules still hold: build-setup files and deletions made by commands are only staged when the tools
wouldn't have asked; secret-shaped files, node_modules/.venv/etc., files over 25 MB and more than
400 new files stay on the computer, and the command's result says so. The synced-tree marker is
updated after each refresh, so the next reply's start doesn't stash. Prompt: `mirrorsRepo` text.
Tests: `ComputerRepoMirrorTests` (real git and shell).

### Still not like Kiro (found 14 November 2026 in his Korg chat 6cac7c12; fixed in the thirteenth follow-up)
Evidence: the saved chat through 13 Nov 6:38 PM (196 steps, 329 tool calls). Fix in this order.
1. **Web search doesn't work.** `web_search` failed 4 of 4 times; `read_web_page` failed 5 of 17
   (HTTP 202 four times, HTTP 403 four times, HTTP 404 once: "The page returned HTTP 202. Try
   again."). The AI fell back to `curl` on Google and the GitHub API from the computer. A 202 from a
   search page is that engine refusing an automated request; find which engine web_search scrapes and
   move to one that answers programs (an API), per the service's own docs. This is why the owner had to
   yell "look it up, you have the internet".
2. **Each step is huge.** About 123,000 prompt tokens per step on average (most 168,144), 24.15
   million over 196 steps. Measure what the tokens are (system prompt, tool schemas, transcript, tool
   results) before changing anything; don't guess.
3. **A running chat isn't saved.** The data repo only gets a chat once its reply ends, so the 14 Nov
   7:00–7:38 AM run (the edit loop in his screenshots) isn't in MAIPA-G-data at all. Save a running
   chat's finished steps as it goes, so a dead phone or computer doesn't lose them.
Also from the 12 November audit list above, still open: steers lost on the phone in the background
(item 8), `update_session_information` on the phone (item 2), `list_files on_computer` from the
phone (item 3).

### Screenshots in a repo chat ran on the phone (fixed 14 November 2026)
His 8:32 AM message in the Korg-Bot chat (a screenshot plus about 20 words) ended "The AI sent
nothing for 14 minutes" after he left the app. `MediaRequest.wanted` called it a picture request:
an image attachment with 30 words or fewer, or any chat that already has pictures plus "fix",
"edit", "change" or "previous" in the message. So nearly every message in a chat full of screenshots
ran on the phone at Low thinking, and iOS froze it in the background (14 minutes of wall time counted
as AI silence; the computer's runner would have said 5 minutes). Now a chat with a repo only counts an
explicit ask (`MediaRequest.asksForMedia`: draw/upscale/recolor/wallpaper/sticker, a making verb with a
picture or video noun, or the picture screen's buttons). Chats without a repo keep the quick edits.
**Still open:** a reply that does run on the phone still dies when iOS freezes the app, and says the AI
went silent. `suspendForBackgroundIfNeeded` is still never called (audit item 7). Make it pause on
`.background` and carry on at `.active`, and never report frozen time as the AI's silence.

### Mac test hang (14 November 2026)
The macOS "AgentCore tests" step hit its 15-minute limit on 6f22bca with 26 tests never finishing; the first stuck one was "list_files can list the real checkout on the computer" (real shell, no Linux guard). Four real-shell tests had no `.enabled(if: onLinux)`: ToolParityTests "run_command puts the exit code first...", "run_command can start a command in the background...", "list_files can list the real checkout on the computer", and ComputerRunnerTests "A failing staged sync never loses the computer's own edits". Guard them (and every new test that uses `ComputerControl.local`) with the Linux-only flag; push with the next code change.

### A missed edit shows the real lines (14 November 2026)
After build 201 the AI still looped on tests/plugins.test.mjs (his 9:43 and 9:56 AM screenshots:
read 20 lines, edit, "didn't work", read 20 lines…). Each miss came back with only
`"old_text" was not found … Call read_file … first`, so it read a small window, retyped the text
from memory and missed again. `ChangeWorkspace.notFoundMessage` now answers with the file's real
lines where it was aiming (the window most like old_text, ±3 lines, at most 80 lines, numbered like
read_file) and tells it to copy from them without reading again. Tests: `EditNotFoundTests`.
Also in this push: the four real-shell tests that hung GitHub's Mac are Linux-only now.

### Next fix, held for the owner's go (14 November 2026): files from the computer never reach the phone
His Korg chat, 10:47 AM: the card "Korg 353 UI fix — unsigned.ipa" stayed on "Still coming from your
computer…" while the AI said the IPA was attached. Cause: `VMMedia.fetch` (Remote/VMProtocol.swift)
pulls each made file through Sprites `exec` with `ComputerControl.readFile`: base64 text, 384 KB per
command, halving down to about 24 KB when output comes back cut. A ~150 MB IPA is hundreds to
thousands of commands, and any failure is `try?`-skipped, so the card waits forever and nothing says
why. `send_file` on the runner reports success once the file is in the run's folder, so the AI
believes it was sent. (The Workstation/canvas only shows files already on the phone, so it can't
help until the file arrives.)
**The fix:** on the runner, a made file over a few MB goes to MAIPA-G-data's `maipa-g-files` release
(named by SHA-256, like saving), streamed with `uploadReleaseAsset`; the state carries the asset, and
the phone streams it down with `downloadReleaseAsset` (both exist). Check the handed-over token can
write MAIPA-G-data first. The card shows a real error and Retry when a file fails, never an endless
"Still coming". `send_file`'s result says the phone has it only once it does. Small files keep the
current route.
**Part 2 of the same held fix: the canvas for replies on the computer.** `list_workstation_files`,
`read_workstation_file` and `write_workstation_file` exist only on the phone (ChatSession ~1522);
`VMTurnRunner.prepare` leaves them out and its prompt note says "the Workstation isn't available".
Almost every reply runs on the computer, so the AI almost never sees the canvas (pictures it made,
saved files, other chats' files). Give the runner the same three tools: the phone sends the
Workstation list with the turn (names, kinds, sizes, ids; no bytes); a read brings the file to the
computer through the MAIPA-G-data release (the chat-file route from build 195, `copy_file_to_computer`);
a write goes back through the release like part 1, and the phone adds it to the canvas when the state
arrives. Drop "the Workstation" from the runner's "aren't available" note once it works.

## Thirteenth follow-up (14 November 2026): the core loop, like Kiro

Owner: "How close is it? -1%", "everything needs to function correctly". Asked whether to fix the
core first: "idgaF". Then: compaction "don't work" (screenshots at 850,000 tokens, "random"), and
"it stops at like 250 steps. You don't."

**Measured first (his Korg chat 6cac7c12, final state, from MAIPA-G-data's history at adb11398):**
1,149 steps, 442 million prompt tokens, 385,000 a step on average, 727,822 at most; 95% of it
cached. In the biggest step: earlier replies' tool results 38%, their tool-call arguments 18%,
the reply before's results 14%, this reply's results 19%. Two replies ended at exactly 250 steps.

**Causes:** compaction only ran on the phone, between replies, after 80% of the 1,050,000-token
window, so a reply on the computer never compacted and one long reply just grew; `fit` only trims
near the full window. `maxSteps` defaulted to 250. `web_search` scraped DuckDuckGo only, which
answers servers HTTP 202. A running chat was held back from MAIPA-G-data for up to 10 minutes, and
not at all while the phone was frozen. Computer files came over in base64 pieces through `exec`.

**Built:**
- **No step limit** on replies (`AgentTurnInput.unlimitedSteps`); sub-agents keep 400.
- **Compaction inside the reply** (`Compaction.swift`, `Runner.compactIfNeeded`), on the phone and
  the computer: before a request that would pass 80% of the window (Kiro's default), or the
  provider's price step if sooner (TeamoRouter's 272K, `Route.priceStepTokens` from
  `context_tier_pricing`), everything before the newest steps (at least 2 steps and 2% of the
  window, Kiro's defaults) goes to the AI as a structured summary (`AssistantTurn.compaction`).
  The steps stay visible; Undo / Restore full memory clear it. If the AI can't summarize, a digest
  of the newest work stands in. Its cost counts in the turn. The phone's own between-replies
  auto-compaction is gone (manual Compact stays).
- **Earlier replies' tool-call arguments** are cut like their results (older 600, previous 4,000
  characters, still valid JSON): about 60,000 tokens a step less on the Korg chat.
- **web_search** tries DuckDuckGo, Bing, Brave Search, then DuckDuckGo Lite; all four parse their
  live pages (checked from the sandbox). If all refuse, the AI is told what each said and what to do
  instead. **read_web_page** reads a page that refuses programs (401/403/406/429/451/503) through
  Jina's free reader, never for an address with a key or signature in it.
- **Running chats saved:** the phone saves a running chat when its reply starts and every 5 minutes
  (was only at the end, or after 10). The runner keeps the chat saved in MAIPA-G-data every 5
  minutes and at the end while the phone hasn't looked for 3 minutes (the poll touches
  `phone-seen`), only over a copy already there, so a deleted chat stays deleted.
- **Computer files reach the phone:** on the computer, `send_file` copies the file (no base64
  loop); a file of 2 MB or more goes to MAIPA-G-data's `maipa-g-files` release by SHA-256
  (`ComputerDataRepo.relay`), and the phone downloads it in the background and checks size and
  checksum (`VMMedia.bring`, `ComputerFileArrivals`). The card says "Coming from your computer…",
  or "Didn't arrive: <reason>" with Retry. The run's folder stays until small files are in.
- The computer gets a token for MAIPA-G-data alone (`contentsToken`, contents:write), every reply,
  renewed every 40 minutes while followed.

**Not in this batch:** the Workstation tools on the computer (part 2 of the held fix); steers lost
on the phone in the background (audit item 8); `update_session_information` on the phone (item 2).

### His test of build 203, 14 November 2026 (Expo chat 0d0d1813), fixed in the next build
- Test 1 (web search) worked: one `web_search`, three pages, `npm view` on the computer, $0.16.
- Test 3 ran on the phone, not the computer, and the chat never said why: `startOnComputer`'s
  fall-back reason went on the chat's turn, but the run started from the chat as it was before,
  so its first update overwrote the reason. Now the run starts from the current chat. (Why the
  computer refused isn't known yet; the next reply that falls back will say.)
- He left the app (test 4); iOS froze the reply mid-answer, and when he came back 11 minutes
  later the watchdog called it "The AI sent nothing for 5 minutes". Now a reply on the phone
  pauses when iOS's background time runs out (`pauseBeforeIOSFreezes`, also when iOS 26's
  continued processing ends) and carries on from where it was when the app opens
  (`resumePausedChats`). A reply on the computer is untouched.
- The chat wasn't saved when the reply started: a pass cut short used up the first save, and the
  hold then waited 5 minutes. The hold now starts only once the chat has really gone up.
- Korg-Bot's `main` has only README.md; his Korg work is on PR #1's branch
  (`maipa-g/build-korg-s-first-rain-based-23ecdd8e`), so test 3 found nothing to do.

### Why replies kept running on the phone (his 6:28-6:31 PM screenshots, 14 November 2026)
"Your computer couldn't take this reply (MAIPA-G's runner is still being installed on it
(Downloading MAIPA-G's runner for this app build))", two minutes apart, for a 16 MB download.
Every app build needs its own runner, installed in the background (`setsid nohup install.sh`).
The install didn't hold the Sprite awake, and a Sprite pauses about 30 seconds after the last
command even with a process running (docs.fly.io/sprites/keeping-sprites-running), so the
download froze and only moved during the phone's checks. Replies ran on the phone meanwhile.
Fixed: the install holds the Sprite with the Tasks API (as runs and tool setup do) and lets go on
exit, curl can't hang (20 s connect, 10 min max), an install whose log hasn't moved in 15 minutes
is restarted, the app starts the install at launch and on foreground (`installRunnerAhead`), and a
reply (or a job) waits up to 4 minutes for an install under way, showing "Getting your computer
ready for this app build (step)…", instead of going to the phone. Checked here: the real install
script for build 205 downloaded and checksum-checked the runner and sent PUT then DELETE for
`maipa-g-runner-install` to a stand-in for the Sprite's socket.

### Save where told, like Kiro (owner, 14 November 2026)
His Korg test 3 found the work on PR #1's branch, but the chat was on main, so it could only open
PR #2 carrying the whole tree. Owner: "if I tell you to save to a branch, you're gonna save to a
branch… make a PR… only push the main". New `switch_branch` (Kiro's `git checkout`): an existing
branch, or `create: true` for a new one from where it is. The staged copy moves in place
(`ChangeWorkspace.switchBase`, staged changes carried), the computer's copy follows before the next
command (`ComputerRepoMirror.followBase`; the runner's mirror can now fetch, with the handed-over
token for private repos), `save_changes` saves on whatever branch it is on, the chat (and its
branch chip) stays on it (`rememberBranchSwitch`, phone or computer), and an open pull request is
only continued from its own branch. Main still goes by the rules / `set_saving_style`. The prompt
says to check other branches and open pull requests before calling a repo empty. Shipped in the
same build: the old "couldn't take this reply" note goes once a reply runs on the computer.

### Held for the next build: GitHub's API on the computer (14 November 2026, 8:49 PM)
switch_branch worked in his Korg chat (the fixes went onto PR #1's branch, CI green), but it
couldn't close PR #2: "I have no GitHub login on this computer and no tool that can close a pull
request." The GitHub connector's tools were phone-only. Replies on the computer now get them
(`VMTurnRunner.gitHubAPITools`, signed in with the handed-over token), and the runner's prompt note
says so and says never to push with git. Kiro closed PR #2 for him meanwhile (both branches had the
same tree). Shipped together with `download_from_github` (owner: "Yes"): the Korg IPA reply couldn't
fetch the loader its CI had just built, as git and curl on the computer have no GitHub sign-in, so it
reused an older one. The tool downloads an Actions artifact or release file onto the computer with
MAIPA-G's sign-in (token to GitHub only, not to the storage address) and unpacks zips, skipping
entries that would land outside the folder. Test 2 itself passed: the 106.6 MB IPA went up to
MAIPA-G-data's files release (asset 749496814) and arrived on the phone checked.

### Held for the next build: find the cause first, never computer steps (owner "Yes", 14 November 2026)
His Korg diagnostics ("UI attachment unverified") got a one-step answer with no tools (309,688
prompt tokens, $0.78) telling him to check the Xcode device log, though the chat's memories said he
has only an iPhone. The prompt now says: when something isn't working, find the actual cause with
the tools before answering and then fix it, never a list of guesses; the person is on an iPhone with
no Mac or PC unless told otherwise, so never steps needing Xcode, a terminal, logs or a cable; and
memories are followed as the person's rules and facts. Committed locally; goes out with the next fix.

### GitHub access on the computer renews itself (owner, 15 November 2026)
"GitHub access shouldn't just be able to expire, doesn't for you." The Korg reply (03:23-06:19
UTC) got "Bad credentials" from 04:22 on: the hour-long tokens could only be renewed by the phone,
which wasn't following. Its edits, reads, the PR check and the 20-minute-stalled IPA upload all
failed. Now the phone hands the run MAIPA-G's own GitHub App (client id, installation id, key: the
same key Autonomous jobs keep in Actions secrets), the runner keeps it in memory only (redacted from
logs, never written to disk; secrets.json.gz is deleted on read), and `HandedOverTokens` makes the
next token itself 10 minutes before the current one ends or as soon as GitHub refuses it (one at a
time). The data-repo token renews with the same narrow reach (MAIPA-G-data, contents:write). Linux
signs with swift-crypto's `_CryptoExtras` (Linux only); its signatures match Node's for a GitHub-style
PKCS#1 key. Tests: `GitHubTokenRenewalTests`.

Also in this build, from his Continuum chat (DeepSeek V4.1 Flash, Max): "Finish cBoy" stopped after
198 minutes with 54 of 133 timing tests still failing, and called mGBA (39/133) the ceiling without
checking the more accurate emulators. The prompt now says finish means keep going until it's done,
and to check the best evidence before calling something a limit. Its shown cost of $38.29 was about
$6 of DeepSeek plus the Korg reply on the same OneProvider balance: the spend-overlap tracker lived
in memory and a relaunch forgot the Korg turn. It's saved now (`BalanceOverlapTracker` Codable,
UserDefaults), and a turn left running for a day stops counting. Plus the held investigate-first and
iPhone-only prompt rules.


### A chosen AI that's briefly down is asked again until it answers (owner, 15 November 2026)
His Continuum chat (DeepSeek V4.1 Flash 1017 on OneProvider, Max) failed at 8:41 and 8:58 AM
Eastern with "OneProvider error (503): Service temporarily unavailable; retry later", and once with
a 502. A 503 got two more tries 4.5 seconds apart and then the reply failed. OneProvider's error
guide says 500-504 are temporary on their side, nothing is wrong with the key or request, and to
retry with a pause. Their own public numbers (api.oneprovider.dev/_status.json) showed errors at
0.1% an hour overnight, 11.5% in the 8 AM Eastern hour and 37% early in the 9 AM hour, while their
status page said all clear. He doesn't want to wait minutes for a reply to start, and doesn't want
another AI swapped in: "it's going to use whatever model I have selected". Now a 503 or 502 asks the
same AI again after 1 second, then every 2 (a Retry-After is kept to, up to 10 seconds), for about
10 minutes, with a notice that goes away the moment it answers; Stop gives up any time. A 404 (model
not there) and an empty stream still give up after two quick retries. Errors the service answers
with no longer count toward the 5-minute silence limit. Tests: `ProviderDownTests`.

### Held for the next build: a reply's runner can't be stopped by anything but Stop (owner, 15 November 2026)
"Shouldn't have been able to stop in the first place." His Continuum reply (started 10:37 AM
Eastern, last saved still running at 10:56) ended at about 11:02 AM with "the runner stopped" and
no last words: the runner and the script that started it were both gone and the log was empty, so
both were killed at once. It had just launched two sub-agents building in two worktrees. The likely
causes are a kill by name (`pkill -f runner` aimed at the cBoy test `runner` also matches
`~/.maipa-g/runner/…`) or the computer running out of memory or restarting. The computer can't be
reached from the sandbox to tell which, and a Retry's new log overwrote the old one. The reply
waited, stopped, until he tapped Retry at about 12:28 PM, and the "Tap retry" note stayed up under
it while it ran again. Now:
- The launch script and the awake hold ignore TERM, HUP and INT; the runner notes each in its log
  and ignores it (a handler, so the commands it starts still stop normally). Stop works as before
  (stop file, then SIGKILL).
- The AI's commands, and everything they start, set `oom_score_adj` 1000, so the out-of-memory
  killer stops a build first, not the runner; the runner asks for -900 with `sudo -n` where allowed.
- When the runner still ends without finishing, the phone asks the computer why (restarted since
  the run began, out-of-memory kills in `dmesg`, the exit code, or both killed at once), says it in
  the note, and carries the reply on by itself as Retry does. That happens only while it keeps
  making steps, at most 20 times a reply. With the app closed, it carries on when the app opens.
- A Retry keeps the last run's log as `runner.log.1`; "Tap retry" notes go once the reply carries on.
Tests: `RunnerStopTests`.

### His screenshots of 15-16 November 2026: saving, git, files and pictures on the computer
From the saved Signer (snes-tas-studio), Korg and diagnostics data:
- **save_changes to main failed six times with "GitHub 422: GitRPC::BadObjectState"**, then worked
  on a new branch. The reply made a probe file with a command, then `delete_file` on it, which
  staged a deletion of a file GitHub never had; every save sent it and GitHub refused the whole
  commit. Now deleting a file made in the chat just unstages it, the mirror drops such deletions,
  and a save drops any left over (`dropDeletionsOfMissingFiles`).
- **"The reset wiped my changes"**: the computer's checkout sat on a detached HEAD at the reply's
  first commit with a stale origin/main, so the AI's own `git reset --soft origin/main`,
  cherry-picks and resets didn't match GitHub, and after a save that opened a pull request it didn't
  know the chat was on that branch. Now the checkout is on the chat's real branch with
  origin/<branch> set; after each save it moves to the saved commit (files untouched, index reset),
  so `git status` there is exactly what's unsaved; the save result says when the chat moved to a
  pull request's branch; a command that undoes unsaved edits says so; the prompt says how git works
  there; run_command no longer says the opposite of the prompt.
- **"IPA didn't come through"**: files under 2 MB come to the phone through the computer, and
  `readFile` refused "Signer build 38.ipa" for its spaces. Paths are now quoted instead.
- **Two screenshots from another chat in the Korg chat**: `~/attachments/` holds every chat's
  files; the Korg AI found the newest photo (a Continuum screenshot) and used
  `show_computer_picture` twice trying to read it. Now that tool refuses other chats' files, a new
  `view_computer_picture` lets the AI look at a picture without putting it in the chat, and the
  prompt says other chats' files aren't this chat's.
- **TeamoRouter's empty wallet** came as HTTP 400 "enterprise_insufficient_balance" and showed as
  a broken request. Now any provider's empty balance is out of credit, the card says so plainly and
  its Add credit opens that provider's page (from its message, else its dashboard), with Try again.
- Old "the runner stopped… Tap retry" notes no longer show under replies that went on and finished.
Asked him about his Korg device-report screenshots and the circled free GLM 5.3 Flash on TeamoRouter.
Tests: `OwnerChatFixesTests`.

### His answers, 16 November 2026: the long message and the "free" GLM
- **"That message didn't even compact in the first place."** The 4,400-character Korg report he
  sent while a reply was running (5:22 PM, 15 November) was shown in full: messages sent while a
  reply runs use `SteerBubble`, which had no shortening, only sent messages (`UserBubble`) did.
  Both now use `LongMessagePreview` (over 1,200 characters or 16 lines) and the same "Show full
  message" sheet.
- **"It's free… make it make sense."** TeamoRouter's glm-5.3-flash-free isn't free: its rate-limits
  page says IDs ending in -free are still billed and 200 a day, and its price list gives it
  $0.000114/$0.0004 per million. MAIPA-G ignored that price and forced every "-free" ID to $0, so
  the picker said Free, 100% off list, and TeamoRouter refused it on his empty wallet. Now its real
  price is read (1% of list when none is given), it isn't free anywhere in MAIPA-G (picker, Free
  filter, routes), the picker says "Needs TeamoRouter balance · 200 a day", and nothing that costs
  anything says 100% off. The empty-balance card for another provider now has "Use a free AI"
  (OpenRouter's real free AIs) and Add credit, and says TeamoRouter's -free models need the wallet
  too. A reply carried on with another AI now names that AI (his retry still read "GPT 6.1 Sol").
Tests: `OwnerChatFixesTests`.

Owner, 16 November 2026: "I didn't ask for a use a free AI button." Taken out: another provider's
empty-balance card has Try again and Add credit (that provider's page), as in build 213. Rule added
to `.kiro/steering/owner-rules.md`: fix what he reports, add nothing he didn't ask for. He hadn't
installed 213 or 214, so this goes out as one build with everything.

### Retry did nothing; opening a chat took ~30 seconds (owner, 16 November 2026)
- **Retry this answer did nothing** (Korg chat, failed TeamoRouter reply, Nemotron picked): Retry
  on a reply that stopped early carried it on but left it "Failed" with the old card and label
  through the whole setup (repo, computer, a 12 MB handover), so nothing looked like it happened;
  and a computer run id left on the chat made the retry follow the old, finished run. Now the reply
  shows as going at once (failure cleared) and an ended run's id is dropped so a new run starts.
- **Opening a chat took ~30 s**: every load and save of a big chat ran the secret check's slow path.
  The OAuth rule matched its own "[REDACTED SECRET]" (and code like `nCode=`), so it grew
  " SECRET]" on each pass, the quick no-change check never passed, and each pass rebuilt the whole
  12 MB chat (5.1 s on the sandbox). Loading then rewrote the file, which made sync upload it again.
  All of it sat on the store's one actor, so a tap waited behind saves and library reloads. Now:
  the rule only takes code/state from an address and never the marker, grown markers collapse to
  one, the patterns compile once; opening reads and decodes off the actor (12 MB chat: 0.17 s) and
  checks for secrets afterwards in the background (files MAIPA-G saved itself aren't checked again).
Tests: `OwnerChatFixesTests`.

## His screenshots of 21 December 2026: slow, failing, and "one photo is too much for the vm"
His words: "Takes so long. For the Simplest stuff. Tools take for ever. A lot of stuff fails. Context
is never the same from what it was if I leave the app for a bit and come back. And I guess one photo
is To much for the vm." Four screenshots of the Signer chat bd0fc0a8 ("Redesign Complete",
snes-tas-studio, GPT-6.3 Astra on his custom gateway `custom-vilao`, Max thinking, Autonomous).

**Measured from the chat in MAIPA-G-data (34 messages, 513 steps):**
- From his 11:23 AM screenshot on, every reply ran on the phone ("the attached files are too big to
  send there"), the 1:57 PM one too, which had no picture. The phone counted every picture in the
  chat against the request's 3 MB: 17 screenshots of 113-198 KB each reached 3.06 MB at that
  message. The computer already gets the chat's files as real files through MAIPA-G-data.
- On the phone the 11:49 AM reply took 123 minutes: 83 of model calls, 3 of tools, and 35 paused
  while he was away (12:28 to 1:04 PM). Five model calls cut off by pauses were thrown away (66 s,
  165 s, 24 s, 50 s, 6 s). Phone calls also took longer to start (55-63 s on average) than the
  computer's just before (24-36 s) with prompts of the same size, probably because the phone sends
  every picture with every call (about 5 MB) over its own connection.
- The AI is most of the wait: each call took 25 s to 3.5 minutes to start; tools took 1-11 s. His
  AI made one tool call per step every time (0 of 491 steps had two; his OneProvider chats had two
  or more in 14-68% of steps), so every search is a whole call. "Where." took 3 calls (2m 47s):
  `update_session_information`, `web_search`, the answer. `update_session_information` had 50 steps
  of its own in this chat, 29 minutes of AI time, and the app never applies it
  (`applySessionInformationUpdates` is still the TODO from 12 November).
- Failures (23 tool calls): GitHub's `api_request` body arrived as `{}` 11 times out of 11 with his
  AI (query 3 of 3), so starting the build workflow failed 10 times with 422 "ref wasn't supplied";
  the sub-agent said "Blocked by the GitHub connector's schema". Cloudflare answered "Authentication
  required" 6 times on the computer in the 9:39 AM reply (the first Cloudflare call, 10:10, already
  failed): the computer gets the phone's access token as it is and can never renew it. The AI then
  sent him to Cloudflare's dashboard, which became the 4 hours of "Which." / "Where." screenshots and
  his 1:57 PM message; the same reply on the phone deployed it itself. His gateway cut one
  `run_command` short ("call input truncated", its own error), one GitHub answer was too big, and
  the rest were ordinary 404s.

**Built (one build):**
- Pictures the computer already has (same size) don't go inside the request again; the runner reads
  its own copies in `~/attachments/` (`VMTurnRunner.chatAttachmentData`). Pictures that aren't there
  go newest first within 3 MB, the newest message's always (`VMTurnRequest.inlineAttachments`); only
  when those alone don't fit does the reply stay on the phone.
- Connector sign-ins on the computer: renewed on the phone before the hand-over when they'd run out
  within 50 minutes (`ConnectorLibrary.renewSignInsForComputer`); while the phone follows the reply,
  once a minute, renewed within 20 minutes and handed over when changed
  (`connector-refresh.json.gz`, `ChatSession.keepComputerSignInsFresh`, its own timer since the
  runner writes no state while a tool waits). On the computer a refused sign-in waits up to 10
  minutes for the phone's next one (`HandedOverSignIns`), then tells the AI to ask the person to open
  MAIPA-G instead of giving steps by hand; after one wait runs out the next refusal doesn't wait.
- `api_request` (GitHub, Telegram and the other built-in APIs) takes the body as JSON text
  (`body_json`); JSON text put in `body` goes as JSON.
- `update_session_information` only rides along with other tool calls, never a step of its own, and
  is skipped for a quick answer (prompt and tool description).
Tests: `ScreenshotChatFixesTests`.

**Not changed:** how fast his AI itself answers (the gateway and Max thinking). Mentioned to him in
one line. The app still doesn't apply `update_session_information` (title, status in the chat list);
mentioned in one line, waiting for his yes.

**Asked him:** what "context is never the same" means when he comes back (the number in the
Context circle, the AI forgetting what it did, or the chat showing something different).

### His answer (21 December 2026, after build 219): the Context circle drops
"I always end up having less… I get the chat to like 50% context. I'll leave it, come back like 23
hours later… and then it's at like 26%."

**Cause, from the chat's 112 saved versions:** the circle shows the newest call's size, and it
drops at the first call of every new reply, never while he's away: 35.0% to 21.5% (9:39 AM reply,
then 10:56 AM), 20.7% to 14.1%, 17.5% to 9.9%. When a new message starts a reply,
`Transcript.messages` cuts earlier replies' tool output (results to 6,000 characters for the last
few messages, 1,500 older; arguments to 4,000 and 600; since 11 and 14 November, to keep calls
small). In this chat that leaves out about 2 million characters, about 565,000-637,000 tokens
(54-61% of the window). Kiro, per kiro.dev/docs/compaction.md, keeps the whole conversation and
only shortens it by compaction near the limit (80% default); its meter only drops then.

**Held for his choice (not built):**
1. Keep everything, like Kiro: earlier replies go as they were, only compaction at 80% shortens
   them. In this chat calls would have been about 75% of the window from 10:56 AM (3.5 times
   bigger) and summarized by 1:57 PM, and the circle drops a lot then. With his AI, calls of
   145-223K tokens started in 17 s on average and 233-366K in 34-40 s (the 9:39 AM reply), so
   bigger calls are slower. Code: `Transcript.messages` sends `call.arguments` and
   `toolResultText(for:)` whole; `condensed`, `condensedArguments` and `ToolResultAge` go;
   `OlderToolOutputTests`, `CompactionTests.olderArgumentsAreCondensed` and the Build 76 fit test
   change to "earlier output goes whole until the window is full".
2. Keep it as now: smaller, faster calls; the circle keeps dropping at each new message.

**His answer: "idFk I guess like you…"**, so 1, Kiro's way (his rule: a choice left to Kiro copies
Kiro's factory behaviour). Built as described in 1, the next build after 219. Tests:
`OlderToolOutputTests`, `ScreenshotChatFixesTests.contextDoesNotDropAtTheNextMessage`, the Build 76
fit test.
