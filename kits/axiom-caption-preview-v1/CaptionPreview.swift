import Foundation
import AppKit
import AVFoundation
import Speech

enum LocalGate: Equatable {
    case ready, blocked(String)
    static func decide(optedIn: Bool, supported: Bool, available: Bool, speech: Bool, microphone: Bool) -> LocalGate {
        guard optedIn else { return .blocked("Listening is off.") }
        guard supported else { return .blocked("On-device speech is unavailable; no cloud fallback.") }
        guard available else { return .blocked("Local speech is temporarily unavailable.") }
        guard speech else { return .blocked("Speech permission is not granted.") }
        guard microphone else { return .blocked("Microphone permission is not granted.") }
        return .ready
    }
}
enum LocalCommand: Equatable {
    case status, help, stop, openBrowser, openSite(URL), openPhotoshop, missingWake, unsupported
    static func parse(_ transcript: String) -> LocalCommand {
        let raw = transcript.trimmingCharacters(in: .whitespacesAndNewlines)
        let prefix = "yo axiom"
        guard raw.lowercased().hasPrefix(prefix) else { return .missingWake }
        let tail = String(raw.dropFirst(prefix.count))
        guard tail.isEmpty || tail.first?.isWhitespace == true || tail.first == "," || tail.first == ":" else { return .missingWake }
        let body = tail.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines.union(CharacterSet(charactersIn: ",:")))
        let simple = body.lowercased().trimmingCharacters(in: CharacterSet(charactersIn: ".!?")).split(whereSeparator: { $0.isWhitespace }).joined(separator: " ")
        switch simple {
        case "status": return .status
        case "help", "": return .help
        case "stop": return .stop
        case "open browser", "open the browser": return .openBrowser
        case "open photoshop", "open adobe photoshop": return .openPhotoshop
        default: break
        }
        guard body.lowercased().hasPrefix("go to ") else { return .unsupported }
        let destination = String(body.dropFirst(6)).trimmingCharacters(in: .whitespacesAndNewlines)
        let name = destination.lowercased().trimmingCharacters(in: CharacterSet(charactersIn: ".!?")).split(whereSeparator: { $0.isWhitespace }).joined(separator: " ")
        let sites = [
          "workbenchq": "https://workbenchq.ai.studio/", "workbench q": "https://workbenchq.ai.studio/",
          "gathered": "https://gathered.ai.studio/", "cina": "https://cinatv.ai.studio/", "cina tv": "https://cinatv.ai.studio/",
          "ricky made it": "https://rickymadeit.ai.studio/", "rickymadeit": "https://rickymadeit.ai.studio/",
          "gardenia": "https://gardeniaeventdecor.ai.studio/", "axiom": "https://axiom-ai.builder.adobe.app/"
        ]
        if let known = sites[name], let url = URL(string: known) { return .openSite(url) }
        // Accept only explicit HTTP(S) syntax. No guessed domains, schemes, embedded credentials, whitespace or commands.
        guard !destination.isEmpty, destination.utf8.count <= 2048,
          !destination.unicodeScalars.contains(where: { CharacterSet.whitespacesAndNewlines.contains($0) || CharacterSet.controlCharacters.contains($0) }),
          !destination.contains("\\"),
          let parts = URLComponents(string: destination),
          let scheme = parts.scheme?.lowercased(), ["https","http"].contains(scheme),
          let host = parts.host, !host.isEmpty, parts.user == nil, parts.password == nil,
          parts.port.map({ (1...65535).contains($0) }) ?? true,
          let url = parts.url, url.host != nil else { return .unsupported }
        return .openSite(url)
    }
}
extension LocalCommand {
    var isDesktopAction: Bool {
        switch self { case .openBrowser,.openSite,.openPhotoshop: return true; default: return false }
    }
}
struct ActionTicket: Equatable {
    let id: UUID
    let session: UUID
    let command: LocalCommand
    let expiresAt: TimeInterval
}
// Main-thread state only; no serialization or durable authorization. Every dispatch consumes a matching ticket before action.
final class OneUsePermitLedger {
    private var pending: ActionTicket?
    private var approved = false
    private func issue(_ command: LocalCommand, session: UUID, now: TimeInterval, approved value: Bool) -> ActionTicket? {
        if let old=pending, now >= old.expiresAt { cancel() }
        guard command.isDesktopAction, pending == nil else { return nil }
        let t=ActionTicket(id:UUID(),session:session,command:command,expiresAt:now+8)
        pending=t;approved=value;return t
    }
    func directRequest(_ command: LocalCommand, session: UUID, now: TimeInterval) -> ActionTicket? {
        issue(command,session:session,now:now,approved:true)
    }
    func unsolicitedProposal(_ command: LocalCommand, session: UUID, now: TimeInterval) -> ActionTicket? {
        issue(command,session:session,now:now,approved:false)
    }
    func approveOnce(_ ticket: ActionTicket, session: UUID, now: TimeInterval) -> Bool {
        guard pending == ticket, ticket.session == session, now < ticket.expiresAt, !approved else { return false }
        approved=true;return true
    }
    func consume(_ ticket: ActionTicket?, command: LocalCommand, session: UUID, now: TimeInterval) -> Bool {
        guard let ticket, pending == ticket, approved, ticket.command == command,
            ticket.session == session, now < ticket.expiresAt else { return false }
        pending=nil;approved=false;return true
    }
    func cancel() { pending=nil;approved=false }
}
protocol DesktopDispatcher {
    func browser(_ result: @escaping (String) -> Void)
    func site(_ url: URL, _ result: @escaping (String) -> Void)
    func photoshop(_ result: @escaping (String) -> Void)
}
struct WorkspaceDispatcher: DesktopDispatcher {
    func browser(_ result: @escaping (String) -> Void) {
        // Resolve the default HTTP handler, not an actual visit to the placeholder URL.
        guard let probe = URL(string: "https://example.invalid/"),
              let app = NSWorkspace.shared.urlForApplication(toOpen: probe) else {
            result("No default browser is installed."); return
        }
        let configuration = NSWorkspace.OpenConfiguration()
        configuration.activates = true
        NSWorkspace.shared.openApplication(at: app, configuration: configuration) { running, error in
            result(error == nil && running != nil ? "Browser opened." : "Browser could not open.")
        }
    }
    func site(_ url: URL, _ result: @escaping (String) -> Void) {
        result(NSWorkspace.shared.open(url) ? "Browser accepted the navigation request." : "Browser could not open that site.")
    }
    func photoshop(_ result: @escaping (String) -> Void) {
        guard let app = NSWorkspace.shared.urlForApplication(withBundleIdentifier: "com.adobe.Photoshop") else {
            result("Photoshop was not found."); return
        }
        let configuration = NSWorkspace.OpenConfiguration()
        configuration.activates = true
        NSWorkspace.shared.openApplication(at: app, configuration: configuration) { running, error in
            result(error == nil && running != nil ? "Photoshop opened." : "Photoshop could not open.")
        }
    }
}
struct CaptionRouter {
    let dispatcher: DesktopDispatcher
    func perform(_ command: LocalCommand, ticket: ActionTicket? = nil, ledger: OneUsePermitLedger, session: UUID, now: TimeInterval, caption: @escaping (String) -> Void) {
        if command.isDesktopAction && !ledger.consume(ticket, command:command, session:session, now:now) {
            caption("No current one-use authorization. No action taken."); return
        }
        switch command {
        case .status: caption("Local caption commands are ready. General Axiom chat is not connected.")
        case .help: caption("Say Yo Axiom, then open browser, go to a known site, open Photoshop, or stop.")
        case .stop: caption("Listening stopped.")
        case .missingWake: caption("No wake phrase. No action taken.")
        case .unsupported: caption("That action is not supported. No action taken.")
        case .openBrowser: caption("Opening browser…"); dispatcher.browser(caption)
        case .openSite(let url): caption("Opening requested site…"); dispatcher.site(url, caption)
        case .openPhotoshop: caption("Opening Photoshop…"); dispatcher.photoshop(caption)
        }
    }
}
final class LocalCaptionSession: NSObject {
    private var engine: AVAudioEngine?
    private let router = CaptionRouter(dispatcher: WorkspaceDispatcher())
    private let permits = OneUsePermitLedger()
    private var tapInstalled = false
    private var task: SFSpeechRecognitionTask?
    private var request: SFSpeechAudioBufferRecognitionRequest?
    private var timeout: Timer?
    private var generation = UUID()
    private(set) var active = false
    private let recognizer = SFSpeechRecognizer(locale: Locale(identifier: "en-US"))
    var onCaption: ((String, Bool) -> Void)?
    // Explicit user button only, no authorization on startup or test path. Permission callbacks never start capture.
    func needsPermissionRequest() -> Bool {
        SFSpeechRecognizer.authorizationStatus() == .notDetermined || AVCaptureDevice.authorizationStatus(for: .audio) == .notDetermined
    }
    func requestPermissionsExplicitly() {
        guard recognizer?.supportsOnDeviceRecognition == true, recognizer?.isAvailable == true else {
            onCaption?("On-device speech is unavailable; no cloud fallback.", false); return
        }
        func microphoneStep() {
            guard SFSpeechRecognizer.authorizationStatus() == .authorized else {
                onCaption?("Speech permission was not granted.", false); return
            }
            switch AVCaptureDevice.authorizationStatus(for: .audio) {
            case .notDetermined:
                AVCaptureDevice.requestAccess(for: .audio) { [weak self] allowed in
                    DispatchQueue.main.async { self?.onCaption?(allowed ? "Ready. Choose Listen locally to begin." : "Microphone permission was not granted.", false) }
                }
            case .authorized: onCaption?("Ready. Choose Listen locally to begin.", false)
            default: onCaption?("Microphone permission was not granted.", false)
            }
        }
        if SFSpeechRecognizer.authorizationStatus() == .notDetermined {
            SFSpeechRecognizer.requestAuthorization { _ in DispatchQueue.main.async { microphoneStep() } }
        } else { microphoneStep() }
    }
    func startExplicitly() {
        stop()
        let speech = SFSpeechRecognizer.authorizationStatus()
        let mic = AVCaptureDevice.authorizationStatus(for: .audio)
        let gate = LocalGate.decide(optedIn: true, supported: recognizer?.supportsOnDeviceRecognition == true,
            available: recognizer?.isAvailable == true, speech: speech == .authorized, microphone: mic == .authorized)
        guard case .ready = gate, let recognizer else {
            if case let .blocked(reason) = gate { onCaption?(reason, false) }
            return
        }
        // Both native OS permissions must already have been explicitly granted. No automatic permission requests.
        let req = SFSpeechAudioBufferRecognitionRequest()
        req.requiresOnDeviceRecognition = true
        req.shouldReportPartialResults = false
        req.contextualStrings = ["Yo Axiom", "Yo Axiom status", "Yo Axiom stop"]
        guard req.requiresOnDeviceRecognition, recognizer.supportsOnDeviceRecognition, recognizer.isAvailable else {
            onCaption?("Local-only speech is unavailable.", false); return
        }
        let eng = AVAudioEngine()
        let input = eng.inputNode
        let format = input.outputFormat(forBus: 0)
        guard format.sampleRate > 0, format.channelCount > 0 else {
            onCaption?("No local microphone input.", false); return
        }
        let token = UUID(); generation = token
        request = req; engine = eng
        input.installTap(onBus: 0, bufferSize: 1024, format: format) { buffer, _ in req.append(buffer) }
        tapInstalled = true
        task = recognizer.recognitionTask(with: req) { [weak self] result, error in
            DispatchQueue.main.async {
                guard let self, self.generation == token, self.active else { return }
                guard self.recognizer?.supportsOnDeviceRecognition == true,
                      self.recognizer?.isAvailable == true else {
                    self.stop(); self.onCaption?("Local recognition unavailable; stopped.", false); return
                }
                if let result, result.isFinal {
                    let command = LocalCommand.parse(result.bestTranscription.formattedString)
                    self.stop()
                    let actionToken = self.generation
                    let now=ProcessInfo.processInfo.systemUptime
                    // The direct, final, wake-phrase-scoped spoken request is the only live issuer.
                    let ticket=self.permits.directRequest(command, session:actionToken, now:now)
                    self.router.perform(command, ticket:ticket, ledger:self.permits, session:actionToken, now:now) { [weak self] text in
                        DispatchQueue.main.async {
                            guard let self, self.generation == actionToken, !self.active else { return }
                            self.onCaption?(text, false)
                        }
                    }
                } else if error != nil {
                    self.stop(); self.onCaption?("Local recognition ended. Nothing sent.", false)
                }
            }
        }
        do {
            eng.prepare(); try eng.start()
            active = true
            onCaption?("Listening locally · say Yo Axiom", true)
            timeout = Timer.scheduledTimer(withTimeInterval: 30, repeats: false) { [weak self] _ in
                self?.stop(); self?.onCaption?("Listening timed out.", false)
            }
        } catch {
            stop(); onCaption?("Microphone could not start.", false)
        }
    }
    func stop() {
        generation = UUID()
        permits.cancel()
        active = false; timeout?.invalidate(); timeout = nil
        engine?.stop()
        if tapInstalled { engine?.inputNode.removeTap(onBus: 0); tapInstalled = false }
        request?.endAudio(); task?.cancel()
        task = nil; request = nil; engine = nil
    }
    deinit { stop() }
}
final class CaptionPreview: NSObject, NSApplicationDelegate {
    let session = LocalCaptionSession()
    private var panel: NSPanel?
    private var captionTimer: Timer?
    private let caption = NSTextField(labelWithString: "")
    private let action = NSButton(title: "Listen locally", target: nil, action: nil)
    func applicationDidFinishLaunching(_ notification: Notification) {
        let p = NSPanel(contentRect: NSRect(x: 160, y: 160, width: 320, height: 100),
                        styleMask: [.titled, .closable, .utilityWindow], backing: .buffered, defer: false)
        p.title = "Axiom · Caption preview"
        p.isMovableByWindowBackground = true
        p.isFloatingPanel = true
        let content = NSStackView(); content.orientation = .vertical; content.alignment = .centerX
        content.spacing = 8; content.edgeInsets = NSEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        caption.font = .systemFont(ofSize: 13, weight: .medium)
        caption.lineBreakMode = .byWordWrapping; caption.maximumNumberOfLines = 3
        caption.preferredMaxLayoutWidth = 290; caption.isHidden = true; caption.alignment = .center
        action.target = self; action.action = #selector(toggle)
        content.addArrangedSubview(caption); content.addArrangedSubview(action)
        p.contentView = content; panel = p
        session.onCaption = { [weak self] text, listening in self?.show(text, listening: listening) }
        p.center(); p.makeKeyAndOrderFront(nil)
    }
    private func show(_ text: String, listening: Bool) {
        captionTimer?.invalidate()
        caption.stringValue = text; caption.isHidden = false
        action.title = listening ? "Stop listening" : "Listen locally"
        if !listening {
            captionTimer = Timer.scheduledTimer(withTimeInterval: 8, repeats: false) { [weak self] _ in
                self?.caption.stringValue = ""; self?.caption.isHidden = true
            }
        }
    }
    @objc private func toggle() {
        if session.active { session.stop(); show("Listening stopped.", listening: false) }
        else if session.needsPermissionRequest() { session.requestPermissionsExplicitly() }
        else { session.startExplicitly() }
    }
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }
    func applicationWillTerminate(_ notification: Notification) { session.stop() }
}

func selfTest() {
    func gate(_ o: Bool=true,_ s: Bool=true,_ a: Bool=true,_ p: Bool=true,_ m: Bool=true) -> LocalGate {
        LocalGate.decide(optedIn:o,supported:s,available:a,speech:p,microphone:m)
    }
    precondition(gate() == .ready)
    precondition(gate(false) == .blocked("Listening is off."))
    precondition(gate(true,false) == .blocked("On-device speech is unavailable; no cloud fallback."))
    precondition(gate(true,true,false) == .blocked("Local speech is temporarily unavailable."))
    precondition(gate(true,true,true,false) == .blocked("Speech permission is not granted."))
    precondition(gate(true,true,true,true,false) == .blocked("Microphone permission is not granted."))
    precondition(LocalCommand.parse("Yo Axiom, status.") == .status)
    precondition(LocalCommand.parse("Do a job") == .missingWake)
    precondition(LocalCommand.parse("Yo Axiom edit anything") == .unsupported)
    precondition(LocalCommand.parse("Yo Axiom help") == .help)
    precondition(LocalCommand.parse("Yo Axiom stop") == .stop)
    precondition(LocalCommand.parse("Yo Axiom open browser.") == .openBrowser)
    precondition(LocalCommand.parse("Yo Axiom open Photoshop") == .openPhotoshop)
    precondition(LocalCommand.parse("Yo Axiom go to WorkBenchQ.") == .openSite(URL(string: "https://workbenchq.ai.studio/")!))
    precondition(LocalCommand.parse("Yo Axiom go to https://example.com/path?q=1") == .openSite(URL(string: "https://example.com/path?q=1")!))
    precondition(LocalCommand.parse("Yo Axiom go to file:///tmp/a") == .unsupported)
    precondition(LocalCommand.parse("Yo Axiom go to javascript:alert(1)") == .unsupported)
    precondition(LocalCommand.parse("Yo Axiom go to https://user:pass@example.com/") == .unsupported)
    precondition(LocalCommand.parse("Yo Axiom go to https://example.com and open Photoshop") == .unsupported)
    precondition(LocalCommand.parse("Yo Axiom go to example.com") == .unsupported)
    precondition(LocalCommand.parse("Yo Axiom open Photoshop and delete files") == .unsupported)
    precondition(LocalCommand.parse("Yo Axiomatic open browser") == .missingWake)
    final class Mock: DesktopDispatcher {
        var calls:[String]=[]
        func browser(_ result: @escaping (String)->Void) { calls.append("browser");result("mock-browser") }
        func site(_ url: URL, _ result: @escaping (String)->Void) { calls.append("site:"+url.absoluteString);result("mock-site") }
        func photoshop(_ result: @escaping (String)->Void) { calls.append("photoshop");result("mock-photoshop") }
    }
    let mock=Mock(), router=CaptionRouter(dispatcher:mock), ledger=OneUsePermitLedger(), session=UUID()
    var captions:[String]=[]
    func run(_ c:LocalCommand,_ t:ActionTicket?=nil,_ now:TimeInterval=1,_ sessionID:UUID?=nil) {
        router.perform(c,ticket:t,ledger:ledger,session:sessionID ?? session,now:now){captions.append($0)}
    }
    for c in [LocalCommand.unsupported,.missingWake,.status,.help,.stop] {run(c)}
    precondition(mock.calls.isEmpty && captions.count==5)
    run(.openBrowser)
    precondition(mock.calls.isEmpty && captions.last!.contains("No current"))
    let browser=ledger.directRequest(.openBrowser,session:session,now:1)!
    run(.openBrowser,browser)
    run(.openBrowser,browser)
    precondition(mock.calls==["browser"])
    let site=LocalCommand.openSite(URL(string:"https://example.com/")!)
    let siteTicket=ledger.directRequest(site,session:session,now:1)!
    run(.openPhotoshop,siteTicket)
    run(site,siteTicket,1,UUID())
    precondition(mock.calls==["browser"])
    run(site,siteTicket)
    let expired=ledger.directRequest(.openPhotoshop,session:session,now:0)!
    run(.openPhotoshop,expired,9)
    precondition(mock.calls==["browser","site:https://example.com/"])
    ledger.cancel()
    let canceled=ledger.directRequest(.openPhotoshop,session:session,now:1)!
    ledger.cancel(); run(.openPhotoshop,canceled)
    precondition(mock.calls.count==2)
    let proposed=ledger.unsolicitedProposal(.openPhotoshop,session:session,now:1)!
    run(.openPhotoshop,proposed)
    precondition(mock.calls.count==2)
    precondition(!ledger.approveOnce(proposed,session:UUID(),now:1))
    precondition(ledger.approveOnce(proposed,session:session,now:1))
    precondition(!ledger.approveOnce(proposed,session:session,now:1))
    run(.openPhotoshop,proposed);run(.openPhotoshop,proposed)
    precondition(mock.calls == ["browser","site:https://example.com/","photoshop"])
    precondition(captions.contains("Opening browser…") && captions.contains("mock-browser") && captions.contains("Opening requested site…") && captions.contains("mock-site") && captions.contains("Opening Photoshop…") && captions.contains("mock-photoshop"))
    precondition(ledger.directRequest(.unsupported,session:session,now:1)==nil)
    let oldOffer=ledger.unsolicitedProposal(.openBrowser,session:session,now:0)!
    precondition(!ledger.approveOnce(oldOffer,session:session,now:8))
    precondition(ledger.directRequest(.openBrowser,session:session,now:9) != nil)
    ledger.cancel()
    final class Silent: DesktopDispatcher {
        var calls=0
        func browser(_ result: @escaping (String)->Void){calls+=1}
        func site(_ url:URL,_ result:@escaping(String)->Void){calls+=1}
        func photoshop(_ result:@escaping(String)->Void){calls+=1}
    }
    let silent=Silent(), silentRouter=CaptionRouter(dispatcher:silent), one=ledger.directRequest(.openBrowser,session:session,now:1)!
    silentRouter.perform(.openBrowser,ticket:one,ledger:ledger,session:session,now:1){_ in}
    silentRouter.perform(.openBrowser,ticket:one,ledger:ledger,session:session,now:1){_ in}
    precondition(silent.calls==1)
    let request=SFSpeechAudioBufferRecognitionRequest();request.requiresOnDeviceRecognition=true;precondition(request.requiresOnDeviceRecognition)
    let idle = LocalCaptionSession(); idle.stop(); idle.stop(); precondition(!idle.active)
    print("40/40 gate, finite parser, mock action, one-use authorization, local request and idle stop CAPTION tests passed; no microphone capture, recognition or actual app launch.")
}
if CommandLine.arguments.contains("--self-test") { selfTest() }
else {
    let app = NSApplication.shared
    let delegate = CaptionPreview()
    app.delegate = delegate; app.setActivationPolicy(.accessory); app.run()
}

