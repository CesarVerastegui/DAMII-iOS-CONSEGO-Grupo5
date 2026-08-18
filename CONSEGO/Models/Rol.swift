import Foundation

struct Rol: Codable {
    var id: Int?
    var name: String
    var description: String
    var icon: String
    var cantidad: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case name = "nombre"
        case description = "descripcion"
        case icon
        case cantidad
    }
    
    init(id: Int? = nil, name: String, description: String = "Permisos asignados", icon: String = "shield.fill", cantidad: String = "1 usuario") {
        self.id = id
        self.name = name
        self.description = description
        self.icon = icon
        self.cantidad = cantidad
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try? container.decode(Int.self, forKey: .id)
        self.name = (try? container.decode(String.self, forKey: .name)) ?? "Rol del Sistema"
        self.description = (try? container.decode(String.self, forKey: .description)) ?? "Permisos asignados"
        self.cantidad = (try? container.decode(String.self, forKey: .cantidad)) ?? "1 usuario"
        self.icon = (try? container.decode(String.self, forKey: .icon)) ?? "shield.fill"
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(id, forKey: .id)
        try container.encode(name, forKey: .name)
        try container.encode(description, forKey: .description)
        try container.encode(icon, forKey: .icon)
        try container.encode(cantidad, forKey: .cantidad)
    }
}
