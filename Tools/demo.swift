import SwiftUI

let size = CGSize(width: 860, height: 430)
let model = Model()

/// Stands in for the camera picture.
struct Person: View {
    var body: some View {
        ZStack {
            Color(red: 0.80, green: 0.85, blue: 0.84)
            RoundedRectangle(cornerRadius: 4).fill(.white.opacity(0.6)).frame(width: 78, height: 104).offset(x: -140, y: -44)
            Capsule().fill(Color(red: 0.93, green: 0.42, blue: 0.27)).frame(width: 196, height: 190).offset(y: 126)
            Circle().fill(Color(red: 0.86, green: 0.65, blue: 0.51)).frame(width: 104)
            Circle().trim(from: 0.5, to: 1).fill(ink).frame(width: 114).offset(y: -6)
            Capsule().fill(ink).frame(width: 34, height: 12).rotationEffect(.degrees(-38)).offset(x: 40, y: -66)
        }
        .frame(width: 400, height: 226).clipped()
    }
}

MainActor.assumeIsolated {
    renderCard("Cambar", "Check yourself\nbefore the call.")
    model.access = .authorized
    UserDefaults.standard.register(defaults: ["mirrored": true])
    render(size: size, seconds: 8.5, still: 3, to: CommandLine.arguments[1]) { t in
        let open = ramp(t, 1.5, 0.25) * (1 - ramp(t, 6.4, 0.25))
        var scene = Scene(size: size)
        scene.icons = [BarIcon(symbol: "camera", active: open > 0.1), BarIcon(symbol: "wifi"), BarIcon(symbol: "battery.75percent")]
        scene.say([(0, "Call in\na minute?"), (1.5, "One click."), (3.6, "Oh.\nThat hair."), (6.5, "Closed.\nCamera off.")], at: t)
        scene.panel = AnyView(Panel(model: model))
        scene.panelX = 424
        scene.panelOpacity = open
        scene.overlay = AnyView(Person().offset(y: 58))
        scene.move([(0, CGPoint(x: 330, y: 330)), (1.3, scene.center(of: 0)), (3, CGPoint(x: 380, y: 340)), (6.2, scene.center(of: 0)), (8, CGPoint(x: 330, y: 330))],
                   clicks: [1.45, 6.35], at: t)
        return scene
    }
}
