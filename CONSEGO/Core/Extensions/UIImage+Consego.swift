import UIKit

extension UIImage {
    /// Loads an image safely, prioritizing SF Symbols and falling back to Asset Catalog.
    static func systemOrAsset(named name: String) -> UIImage? {
        if let systemImage = UIImage(systemName: name) {
            return systemImage
        }
        return UIImage(named: name)
    }
}
