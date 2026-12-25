import AVFoundation
import SwiftUI

/// The camera runs only while the panel is open. Nothing is recorded.
final class Model: ObservableObject {
    @Published var access = AVCaptureDevice.authorizationStatus(for: .video)
    @Published var cameras: [AVCaptureDevice] = []
    @Published var selected = UserDefaults.standard.string(forKey: "camera") ?? ""
    @Published var error: String?
    let session = AVCaptureSession()
    private let queue = DispatchQueue(label: "camera")
    private var isOpen = false

    func open() {
        isOpen = true
        access = AVCaptureDevice.authorizationStatus(for: .video)
        if access == .authorized { start() }
    }

    func requestAccess() {
        AVCaptureDevice.requestAccess(for: .video) { _ in DispatchQueue.main.async { if self.isOpen { self.open() } } }
    }

    func close() {
        isOpen = false
        queue.async { self.session.stopRunning() }
    }

    func select(_ id: String) {
        selected = id
        UserDefaults.standard.set(id, forKey: "camera")
        start()
    }

    private func start() {
        cameras = AVCaptureDevice.DiscoverySession(deviceTypes: [.builtInWideAngleCamera, .external, .continuityCamera],
                                                   mediaType: .video, position: .unspecified).devices
        guard let camera = cameras.first(where: { $0.uniqueID == selected }) ?? AVCaptureDevice.default(for: .video) else {
            return error = "No camera found"
        }
        selected = camera.uniqueID
        error = nil
        queue.async {
            self.session.beginConfiguration()
            self.session.inputs.forEach(self.session.removeInput)
            if let input = try? AVCaptureDeviceInput(device: camera), self.session.canAddInput(input) {
                self.session.addInput(input)
            } else {
                DispatchQueue.main.async { self.error = "Could not open \(camera.localizedName)" }
            }
            self.session.commitConfiguration()
            // The panel may have closed while the camera was being set up.
            DispatchQueue.main.async { if self.isOpen { self.queue.async { self.session.startRunning() } } }
        }
    }
}

struct Preview: NSViewRepresentable {
    let session: AVCaptureSession
    let mirrored: Bool

    func makeNSView(context: Context) -> NSView {
        let view = NSView()
        let layer = AVCaptureVideoPreviewLayer(session: session)
        layer.videoGravity = .resizeAspectFill
        view.layer = layer
        view.wantsLayer = true
        return view
    }

    func updateNSView(_ view: NSView, context: Context) {
        (view.layer as? AVCaptureVideoPreviewLayer)?.connection?.automaticallyAdjustsVideoMirroring = false
        (view.layer as? AVCaptureVideoPreviewLayer)?.connection?.isVideoMirrored = mirrored
    }
}

struct Panel: View {
    @ObservedObject var model: Model
    @AppStorage("mirrored") private var mirrored = true

    var body: some View {
        VStack(spacing: 0) {
            PanelHeader(subtitle: "Off when this panel is closed") {
                Toggle("Mirror", isOn: $mirrored).toggleStyle(.checkbox).font(.caption)
            }
            switch model.access {
            case .authorized: preview
            case .notDetermined:
                PermissionNote(text: "Cambar needs the camera to show you a preview. Nothing is recorded.",
                               button: "Allow camera", action: model.requestAccess)
            default:
                PermissionNote(text: "Camera access is off for Cambar.", button: "Open Settings") {
                    openPrivacySettings("Privacy_Camera")
                }
            }
            Divider()
            PanelFooter()
        }
        .frame(width: 400)
    }

    private var preview: some View {
        VStack(spacing: 0) {
            ZStack {
                Color.black
                if let error = model.error { Text(error).foregroundStyle(.white) }
                else { Preview(session: model.session, mirrored: mirrored).id(model.selected) }
            }
            .frame(height: 225)
            if model.cameras.count > 1 {
                Picker("Camera", selection: Binding(get: { model.selected }, set: model.select)) {
                    ForEach(model.cameras, id: \.uniqueID) { Text($0.localizedName).tag($0.uniqueID) }
                }
                .padding(14)
            }
        }
    }
}

let model = Model()
MenuApp(symbol: "camera", onOpen: model.open, onClose: model.close, panel: Panel(model: model)).run()
