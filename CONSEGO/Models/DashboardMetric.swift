import UIKit

struct DashboardMetric {
    let title: String
    var value: String
    let iconName: String
    let r: CGFloat
    let g: CGFloat
    let b: CGFloat
    
    var color: UIColor {
        return UIColor(red: r, green: g, blue: b, alpha: 1.0)
    }
}

struct DashboardStats: Codable {
    var totalSolicitudes: Int
    var solicitudesPendientes: Int
    var solicitudesAprobadas: Int
    var solicitudesImplementadas: Int
    var solicitudesRechazadas: Int
    var totalPlataformasActivas: Int
    var totalUsuariosActivos: Int
    
    var tasaExito: String {
        let completadas = solicitudesAprobadas + solicitudesImplementadas
        guard totalSolicitudes > 0 else { return "0%" }
        let porcentaje = Int(round(Double(completadas) / Double(totalSolicitudes) * 100))
        return "\(porcentaje)%"
    }
}
