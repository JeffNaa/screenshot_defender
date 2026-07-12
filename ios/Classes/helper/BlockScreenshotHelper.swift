import UIKit

class BlockScreenshotHelper {
    /// The secure text field whose secure canvas hosts the app window layer.
    private let secureField = UITextField()
    private var isConfigured = false

    /// Returns the key window of the active foreground scene, if available.
    private var keyWindow: UIWindow? {
        return UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .filter { $0.activationState == .foregroundActive }
            .first?
            .windows
            .first(where: { $0.isKeyWindow })
    }

    /// Re-parents the app window layer into the secure text field's canvas.
    ///
    /// This must run while `isSecureTextEntry` is already `true`: the secure
    /// canvas layer (`_UITextLayoutCanvasView`) is only inserted into
    /// `secureField.layer.sublayers` once secure entry is enabled. Re-parenting
    /// before that grabs an offset placeholder sublayer, which shifts the whole
    /// UI and leaves screenshots unprotected. The sublayer index also
    /// differs by iOS version.
    private func configure() {
        guard !isConfigured, let window = keyWindow, !window.subviews.contains(secureField) else { return }

        // Pin to the window's top-left, NOT its center. Re-parenting the window
        // layer places it in `secureField.layer`'s coordinate space; if the field
        // is centered, that space's origin is at screen center and the window ends
        // up offset by half the screen toward the bottom-right (跑位). Anchoring at
        // the top-left keeps the coordinate origin at (0,0) so the window renders
        // full-screen.
        secureField.translatesAutoresizingMaskIntoConstraints = false
        window.addSubview(secureField)
        secureField.leadingAnchor.constraint(equalTo: window.leadingAnchor).isActive = true
        secureField.topAnchor.constraint(equalTo: window.topAnchor).isActive = true

        window.layer.superlayer?.addSublayer(secureField.layer)
        if #available(iOS 17.0, *) {
            secureField.layer.sublayers?.last?.addSublayer(window.layer)
        } else {
            secureField.layer.sublayers?.first?.addSublayer(window.layer)
        }

        isConfigured = true
    }

    func blockScreenshot() {
        // Enable secure entry first so the secure canvas layer exists, then
        // re-parent the window layer into it.
        secureField.isSecureTextEntry = true
        configure()
    }

    func unblockScreenshot() {
        secureField.isSecureTextEntry = false
    }
}
