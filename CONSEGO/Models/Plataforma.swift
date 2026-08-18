import Foundation

struct Plataforma: Codable {
    var id: Int?
    var name: String
    var description: String
    var type: String
    var criticality: String
    var icon: String
    var state: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case name = "nombre"
        case description = "descripcion"
        case type = "tipo"
        case criticality = "criticidad"
        case icon
        case state = "activa"
    }
    
    init(id: Int? = nil, name: String, description: String = "Plataforma empresarial", type: String = "CLOUD", criticality: String = "ALTA", icon: String = "server.rack", state: String = "ACTIVO") {
        self.id = id
        self.name = name
        self.description = description
        self.type = type
        self.criticality = criticality
        self.icon = icon
        self.state = state
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try? container.decode(Int.self, forKey: .id)
        self.name = (try? container.decode(String.self, forKey: .name)) ?? "Plataforma"
        self.description = (try? container.decode(String.self, forKey: .description)) ?? "Gestión de accesos"
        self.type = (try? container.decode(String.self, forKey: .type)) ?? "CLOUD"
        self.criticality = (try? container.decode(String.self, forKey: .criticality)) ?? "ALTA"
        
        if let esActiva = try? container.decode(Bool.self, forKey: .state) {
            self.state = esActiva ? "ACTIVO" : "INACTIVO"
        } else {
            self.state = "ACTIVO"
        }
        
        self.icon = (try? container.decode(String.self, forKey: .icon)) ?? "server.rack"
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(id, forKey: .id)
        try container.encode(name, forKey: .name)
        try container.encode(description, forKey: .description)
        try container.encode(type, forKey: .type)
        try container.encode(criticality, forKey: .criticality)
        try container.encode(icon, forKey: .icon)
        try container.encode(state == "ACTIVO", forKey: .state)
    }
}
