// A mouse, another program to drag files from and to, and a clipboard with a secret.
import AppKit
let a = CommandLine.arguments
func post(_ t: CGEventType, _ p: CGPoint) {
    CGEvent(mouseEventSource: nil, mouseType: t, mouseCursorPosition: p, mouseButton: .left)?.post(tap: .cghidEventTap)
    usleep(25_000)
}
func p(_ i: Int) -> CGPoint { CGPoint(x: Double(a[i])!, y: Double(a[i + 1])!) }
func glide(_ from: CGPoint, _ to: CGPoint, _ t: CGEventType) {
    for i in 1...20 { let k = Double(i) / 20; post(t, CGPoint(x: from.x + (to.x - from.x) * k, y: from.y + (to.y - from.y) * k)) }
}
final class From: NSView, NSDraggingSource {
    func draggingSession(_ s: NSDraggingSession, sourceOperationMaskFor c: NSDraggingContext) -> NSDragOperation { [.copy, .generic] }
    func draggingSession(_ s: NSDraggingSession, endedAt: NSPoint, operation: NSDragOperation) { say("taken: \(operation.rawValue)") }
    override func acceptsFirstMouse(for event: NSEvent?) -> Bool { true }
    override func mouseDown(with e: NSEvent) {}
    override func mouseDragged(with e: NSEvent) {
        let item = NSDraggingItem(pasteboardWriter: URL(fileURLWithPath: a[2]) as NSURL)
        item.setDraggingFrame(NSRect(x: 60, y: 60, width: 40, height: 40), contents: NSWorkspace.shared.icon(forFile: a[2]))
        beginDraggingSession(with: [item], event: e, source: self)
    }
    override func draw(_ r: NSRect) { NSColor.systemTeal.setFill(); r.fill() }
}
final class To: NSView {
    override func draggingEntered(_ s: NSDraggingInfo) -> NSDragOperation { .copy }
    override func performDragOperation(_ s: NSDraggingInfo) -> Bool {
        for u in s.draggingPasteboard.readObjects(forClasses: [NSURL.self]) as? [URL] ?? [] { say("got: \(u.path)") }
        return true
    }
    override func draw(_ r: NSRect) { NSColor.systemOrange.setFill(); r.fill() }
}
func say(_ s: String) {
    let h = FileHandle(forWritingAtPath: a[3]) ?? { FileManager.default.createFile(atPath: a[3], contents: nil); return FileHandle(forWritingAtPath: a[3])! }()
    h.seekToEndOfFile(); h.write((s + "\n").data(using: .utf8)!)
}
switch a[1] {
case "move": post(.mouseMoved, p(2)); post(.mouseMoved, CGPoint(x: p(2).x + 1, y: p(2).y))
case "click": post(.mouseMoved, p(2)); usleep(200_000); post(.leftMouseDown, p(2)); post(.leftMouseUp, p(2))
case "take": post(.mouseMoved, p(2)); usleep(200_000); post(.leftMouseDown, p(2)); glide(p(2), p(4), .leftMouseDragged)
    // Held still for a moment, and then let go somewhere near.
    for i in 0..<30 { post(.leftMouseDragged, CGPoint(x: p(4).x + Double(i % 2), y: p(4).y)); usleep(30_000) }
    if a.count > 6 { glide(p(4), p(6), .leftMouseDragged); post(.leftMouseUp, p(6)) } else { post(.leftMouseUp, p(4)) }
case "secret":
    let b = NSPasteboard.general; b.clearContents()
    b.setString(a[2], forType: .string); b.setString("", forType: NSPasteboard.PasteboardType("org.nspasteboard.ConcealedType"))
case "slow": // Emptied first, and filled a good while later.
    let b = NSPasteboard.general; b.clearContents(); usleep(1_500_000); b.setString(a[2], forType: .string)
case "peer":
    let app = NSApplication.shared; app.setActivationPolicy(.regular)
    let h = NSScreen.main!.frame.height
    let w = NSWindow(contentRect: NSRect(x: 40, y: h - 560, width: 400, height: 200), styleMask: [.titled], backing: .buffered, defer: false)
    let from = From(frame: NSRect(x: 0, y: 0, width: 195, height: 200)), to = To(frame: NSRect(x: 200, y: 0, width: 200, height: 200))
    to.registerForDraggedTypes([.fileURL]); w.contentView!.addSubview(from); w.contentView!.addSubview(to)
    w.level = .floating; w.makeKeyAndOrderFront(nil); app.activate(ignoringOtherApps: true); app.run()
default: exit(2)
}
