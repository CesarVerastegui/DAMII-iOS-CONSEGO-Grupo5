import UIKit

extension UIViewController {
    /// Pushes a view controller if within a navigation controller, or presents modally wrapped in a UINavigationController.
    func navigateTo(_ viewController: UIViewController, animated: Bool = true) {
        if let nav = self.navigationController {
            nav.pushViewController(viewController, animated: animated)
        } else {
            let navController = UINavigationController(rootViewController: viewController)
            navController.modalPresentationStyle = .fullScreen
            self.present(navController, animated: animated)
        }
    }
    
    /// Instantiates a view controller from the Main storyboard using its identifier.
    func instantiateFromMainStoryboard<T: UIViewController>(identifier: String) -> T? {
        let storyboard = UIStoryboard(name: AppConstants.Storyboard.main, bundle: nil)
        return storyboard.instantiateViewController(withIdentifier: identifier) as? T
    }
}
