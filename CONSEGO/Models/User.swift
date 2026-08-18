import Foundation

struct User: Codable, Identifiable {
    var id: UUID = UUID()
    let nombre: String
    let username: String
    let email: String
    let rol: String
    var estado: String // "ACTIVO" o "INACTIVO"
    var password: String?
    
    // Inicializador conveniente
    init(id: UUID = UUID(), nombre: String, username: String, email: String, rol: String, estado: String = "ACTIVO", password: String? = "123456") {
        self.id = id
        self.nombre = nombre
        self.username = username
        self.email = email
        self.rol = rol
        self.estado = estado
        self.password = password
    }
}
