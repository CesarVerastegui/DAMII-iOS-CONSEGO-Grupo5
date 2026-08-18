import Foundation

struct SolicitudItem: Codable {
    var id: Int?
    var codigo: String
    var fecha: String
    var plataforma: String
    var analista: String
    var estado: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case codigo
        case fecha = "fechaSolicitud"
        case plataforma
        case analista = "usuario"
        case estado
    }
    
    init(id: Int? = nil, codigo: String = "SOL-2026-0001", fecha: String = "Hoy", plataforma: String = "AWS", analista: String = "Mathias", estado: String = "APROBADO") {
        self.id = id
        self.codigo = codigo
        self.fecha = fecha
        self.plataforma = plataforma
        self.analista = analista
        self.estado = estado
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try? container.decode(Int.self, forKey: .id)
        
        if let cod = try? container.decode(String.self, forKey: .codigo), !cod.isEmpty {
            self.codigo = cod
        } else if let idVal = self.id {
            self.codigo = String(format: "SOL-2026-%04d", idVal)
        } else {
            self.codigo = "SOL-2026-0001"
        }
        
        self.fecha = (try? container.decode(String.self, forKey: .fecha)) ?? "Reciente"
        self.plataforma = (try? container.decode(String.self, forKey: .plataforma)) ?? "Plataforma"
        self.analista = (try? container.decode(String.self, forKey: .analista)) ?? "Usuario"
        self.estado = (try? container.decode(String.self, forKey: .estado)) ?? "APROBADO"
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(id, forKey: .id)
        try container.encode(codigo, forKey: .codigo)
        try container.encode(fecha, forKey: .fecha)
        try container.encode(plataforma, forKey: .plataforma)
        try container.encode(analista, forKey: .analista)
        try container.encode(estado, forKey: .estado)
    }
}
