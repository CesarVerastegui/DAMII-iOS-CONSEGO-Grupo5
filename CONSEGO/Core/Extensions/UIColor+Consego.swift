import UIKit

extension UIColor {
    
    // MARK: - Status Badge Colors (Direct under UIColor)
    enum Status {
        static let greenText = UIColor(red: 0.18, green: 0.57, blue: 0.27, alpha: 1.0)
        static let greenBackground = UIColor(red: 0.88, green: 0.96, blue: 0.90, alpha: 1.0)
        
        static let redText = UIColor(red: 0.73, green: 0.22, blue: 0.22, alpha: 1.0)
        static let redBackground = UIColor(red: 1.00, green: 0.89, blue: 0.89, alpha: 1.0)
        
        static let blueText = UIColor(red: 0.12, green: 0.53, blue: 0.90, alpha: 1.0)
        static let blueBackground = UIColor(red: 0.88, green: 0.93, blue: 1.00, alpha: 1.0)
        
        static let orangeText = UIColor(red: 0.78, green: 0.45, blue: 0.14, alpha: 1.0)
        static let orangeBackground = UIColor(red: 1.00, green: 0.95, blue: 0.87, alpha: 1.0)
        
        static let grayText = UIColor(red: 0.40, green: 0.40, blue: 0.40, alpha: 1.0)
        static let grayBackground = UIColor(white: 0.93, alpha: 1.0)
        
        static let aprobado = greenText
        static let rechazado = redText
        static let implementado = blueText
        static let enAnalisis = orangeText
        static let pendiente = orangeText
    }
    
    // MARK: - Namespace Consego
    enum Consego {
        static let navy = UIColor(red: 44/255, green: 62/255, blue: 80/255, alpha: 1.0)
        static let darkBlue = UIColor(red: 0.17, green: 0.24, blue: 0.31, alpha: 1.0)
        static let background = UIColor(red: 242/255, green: 245/255, blue: 248/255, alpha: 1.0)
        static let cardBackground = UIColor.white
        static let accent = UIColor(red: 0.12, green: 0.53, blue: 0.90, alpha: 1.0)
        static let textPrimary = UIColor(red: 0.15, green: 0.20, blue: 0.25, alpha: 1.0)
        static let textSecondary = UIColor(red: 0.50, green: 0.55, blue: 0.60, alpha: 1.0)
        static let border = UIColor(red: 0.88, green: 0.90, blue: 0.93, alpha: 1.0)
        
        typealias Status = UIColor.Status
    }
    
    // MARK: - Direct Properties Fallback
    static let consegoNavy = Consego.navy
    static let consegoDarkBlue = Consego.darkBlue
    static let consegoBackground = Consego.background
    static let consegoCardBackground = Consego.cardBackground
}
