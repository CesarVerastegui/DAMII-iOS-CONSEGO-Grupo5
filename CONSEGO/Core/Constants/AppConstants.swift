import Foundation

enum AppConstants {
    enum Storyboard {
        static let main = "Main"
        
        enum Identifiers {
            static let loginVC = "LoginViewControllerID"
            static let menuVC = "MenuViewControllerID"
            static let solicitudesVC = "SolicitudesViewControllerID"
            static let plataformaVC = "PlataformaViewControllerID"
            static let rolVC = "RolViewControllerID"
            static let usuarioVC = "UsuarioViewControllerID"
        }
    }
    
    enum CellIdentifiers {
        static let dashboardCell = "DashboardTableViewCell"
        static let accesoRapidoCell = "AccesoRapidoTableViewCell"
        static let solicitudCell = "SolicitudTableViewCell"
        static let plataformaCell = "PlataformaCell"
        static let rolCell = "RolCell"
        static let usuarioCell = "UsuarioCell"
    }
}
