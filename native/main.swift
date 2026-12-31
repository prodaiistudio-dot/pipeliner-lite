import AppKit
import WebKit

final class AppDelegate: NSObject, NSApplicationDelegate, WKScriptMessageHandler, WKNavigationDelegate {
    var window: NSWindow!; var webView: WKWebView!
    let fm = FileManager.default
    var dataFile: URL { fm.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0].appendingPathComponent("studio.prodai.pipeliner.lite", isDirectory: true).appendingPathComponent("board.json") }
    func applicationDidFinishLaunching(_ notification: Notification) {
        let controller = WKUserContentController(); controller.add(self, name: "pipeliner")
        let config = WKWebViewConfiguration(); config.userContentController = controller; config.websiteDataStore = .nonPersistent()
        webView = WKWebView(frame: .zero, configuration: config); webView.navigationDelegate = self
        window = NSWindow(contentRect: NSRect(x:0,y:0,width:1250,height:800), styleMask:[.titled,.closable,.miniaturizable,.resizable], backing:.buffered,defer:false)
        window.title = "Pipeliner Lite"; window.minSize = NSSize(width:760,height:560); window.contentView = webView; window.center(); window.makeKeyAndOrderFront(nil)
        let root = Bundle.main.resourceURL!.appendingPathComponent("web",isDirectory:true); webView.loadFileURL(root.appendingPathComponent("index.html"),allowingReadAccessTo:root)
        NSApplication.shared.activate(ignoringOtherApps:true)
    }
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy)->Void) { decisionHandler(navigationAction.request.url?.isFileURL == true ? .allow : .cancel) }
    func call(_ function:String, _ value:Any) { guard let data=try? JSONSerialization.data(withJSONObject:[value]), let json=String(data:data,encoding:.utf8) else{return};webView.evaluateJavaScript("window.\(function)?.(\(json)[0])",completionHandler:nil) }
    func userContentController(_ userContentController:WKUserContentController,didReceive message:WKScriptMessage){
        guard message.frameInfo.isMainFrame, let body=message.body as? [String:Any], let type=body["type"] as? String else{return}
        switch type {
        case "load":
            if !fm.fileExists(atPath:dataFile.path) { call("loadLiteState",["version":1,"projects":[]]);return }
            do { let bytes=try Data(contentsOf:dataFile); let obj=try JSONSerialization.jsonObject(with:bytes); guard let board=obj as? [String:Any], board["version"] as? Int == 1, board["projects"] is [[String:Any]] else{throw CocoaError(.fileReadCorruptFile)};call("loadLiteState",board) } catch { call("liteNotice","Не удалось открыть сохранённые данные. Файл не изменён.") }
        case "save":
            guard let obj=body["data"] as? [String:Any],obj["version"] as? Int == 1,obj["projects"] is [[String:Any]] else{return}
            do { let data=try JSONSerialization.data(withJSONObject:obj,options:[.prettyPrinted,.sortedKeys]);if data.count>30_000_000{throw CocoaError(.fileWriteOutOfSpace)};try fm.createDirectory(at:dataFile.deletingLastPathComponent(),withIntermediateDirectories:true);try data.write(to:dataFile,options:.atomic) } catch { call("liteNotice","Ошибка сохранения. Сделайте резервную копию.") }
        case "import":
            let panel=NSOpenPanel();panel.canChooseDirectories=false;panel.canChooseFiles=true;panel.allowsMultipleSelection=false
            panel.beginSheetModal(for:window){ response in
                guard response == .OK, let url=panel.url else{return}
                do { let size=(try url.resourceValues(forKeys:[.fileSizeKey])).fileSize ?? 0;guard size<30_000_000 else{throw CocoaError(.fileReadUnknown)};let raw=try Data(contentsOf:url);let obj=try JSONSerialization.jsonObject(with:raw);self.call("importLiteState",obj) } catch { self.call("liteNotice","Не удалось прочитать резервную копию.") }
            }
        case "export":
            guard let name=body["name"] as? String,let content=body["text"] as? String,content.utf8.count<35_000_000 else{return}
            let panel=NSSavePanel();panel.nameFieldStringValue=URL(fileURLWithPath:name).lastPathComponent;panel.beginSheetModal(for:window){response in guard response == .OK,let url=panel.url else{return};do {try content.write(to:url,atomically:true,encoding:.utf8);self.call("liteNotice","Файл сохранён") }catch{self.call("liteNotice","Ошибка экспорта")}}
        default: break
        }
    }
}
let app=NSApplication.shared;let delegate=AppDelegate();app.delegate=delegate;app.setActivationPolicy(.regular);app.run()
