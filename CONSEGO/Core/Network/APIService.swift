import Foundation

final class APIService {
    
    static let shared = APIService()
    var baseURL: String = "http://localhost:5065/api"
    private let session: URLSession
    
    private init(session: URLSession = .shared) {
        self.session = session
    }
    
    func obtenerPlataformas(completion: @escaping (Result<[Plataforma], Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/plataformas") else {
            completion(.success(datosPlataformasPorDefecto()))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 4.0
        
        session.dataTask(with: request) { [weak self] data, response, error in
            guard let self = self else { return }
            if let data = data,
               let httpResponse = response as? HTTPURLResponse,
               (200...299).contains(httpResponse.statusCode),
               let plataformas = try? JSONDecoder().decode([Plataforma].self, from: data) {
                DispatchQueue.main.async { completion(.success(plataformas)) }
                return
            }
            DispatchQueue.main.async { completion(.success(self.datosPlataformasPorDefecto())) }
        }.resume()
    }
    
    func obtenerRoles(completion: @escaping (Result<[Rol], Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/roles") else {
            completion(.success(datosRolesPorDefecto()))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 4.0
        
        session.dataTask(with: request) { [weak self] data, response, error in
            guard let self = self else { return }
            if let data = data,
               let httpResponse = response as? HTTPURLResponse,
               (200...299).contains(httpResponse.statusCode),
               let roles = try? JSONDecoder().decode([Rol].self, from: data) {
                DispatchQueue.main.async { completion(.success(roles)) }
                return
            }
            DispatchQueue.main.async { completion(.success(self.datosRolesPorDefecto())) }
        }.resume()
    }
    
    func obtenerSolicitudes(completion: @escaping (Result<[SolicitudItem], Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/solicitudes") else {
            completion(.success(datosSolicitudesPorDefecto()))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 4.0
        
        session.dataTask(with: request) { [weak self] data, response, error in
            guard let self = self else { return }
            if let data = data,
               let httpResponse = response as? HTTPURLResponse,
               (200...299).contains(httpResponse.statusCode),
               let solicitudes = try? JSONDecoder().decode([SolicitudItem].self, from: data) {
                DispatchQueue.main.async { completion(.success(solicitudes)) }
                return
            }
            DispatchQueue.main.async { completion(.success(self.datosSolicitudesPorDefecto())) }
        }.resume()
    }
    
    func obtenerDashboardStats(completion: @escaping (Result<DashboardStats, Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/dashboard") else {
            completion(.success(datosDashboardPorDefecto()))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 4.0
        
        session.dataTask(with: request) { [weak self] data, response, error in
            guard let self = self else { return }
            if let data = data,
               let httpResponse = response as? HTTPURLResponse,
               (200...299).contains(httpResponse.statusCode),
               let stats = try? JSONDecoder().decode(DashboardStats.self, from: data) {
                DispatchQueue.main.async { completion(.success(stats)) }
                return
            }
            DispatchQueue.main.async { completion(.success(self.datosDashboardPorDefecto())) }
        }.resume()
    }
    
    private func datosPlataformasPorDefecto() -> [Plataforma] {
        return [
            Plataforma(id: 1, name: "GitHub Organization", description: "Control de versiones y repositorios", type: "CLOUD", criticality: "ALTA", icon: "terminal.fill", state: "ACTIVO"),
            Plataforma(id: 2, name: "AWS Production", description: "Infraestructura Cloud Principal", type: "CLOUD", criticality: "ALTA", icon: "cloud.fill", state: "ACTIVO"),
            Plataforma(id: 3, name: "Azure Enterprise", description: "Servicios de nube y Azure AD", type: "CLOUD", criticality: "ALTA", icon: "cloud.fill", state: "ACTIVO"),
            Plataforma(id: 4, name: "Salesforce CRM", description: "Gestión Comercial y Clientes", type: "SAAS", criticality: "MEDIA", icon: "person.crop.circle.badge.checkmark", state: "ACTIVO"),
            Plataforma(id: 5, name: "SAP ERP Core", description: "Finanzas y Contabilidad Central", type: "ON-PREMISE", criticality: "ALTA", icon: "server.rack", state: "ACTIVO"),
            Plataforma(id: 6, name: "Oracle DB Cluster", description: "Bases de Datos Transaccionales", type: "DATABASE", criticality: "ALTA", icon: "cylinder.split.1x2.fill", state: "INACTIVO"),
            Plataforma(id: 7, name: "Jira Software", description: "Gestión Ágil y Proyectos", type: "SAAS", criticality: "BAJA", icon: "doc.text.fill", state: "ACTIVO"),
            Plataforma(id: 8, name: "VMs On-Premise", description: "Servidores virtuales locales", type: "ON-PREMISE", criticality: "ALTA", icon: "cpu.fill", state: "ACTIVO")
        ]
    }
    
    private func datosRolesPorDefecto() -> [Rol] {
        return [
            Rol(id: 1, name: "Admin", description: "Acceso total y configuración", icon: "shield.fill", cantidad: "2 usuarios"),
            Rol(id: 2, name: "AnalistaSeguridad", description: "Revisa y aprueba solicitudes", icon: "checkmark.seal.fill", cantidad: "4 usuarios"),
            Rol(id: 3, name: "Solicitante", description: "Crea y consulta solicitudes de acceso", icon: "person.fill", cantidad: "12 usuarios"),
            Rol(id: 4, name: "Infra", description: "Implementa accesos en servidores", icon: "cpu.fill", cantidad: "6 usuarios"),
            Rol(id: 5, name: "Auditor", description: "Solo lectura y revisión de logs", icon: "doc.text.magnifyingglass", cantidad: "3 usuarios")
        ]
    }
    
    private func datosSolicitudesPorDefecto() -> [SolicitudItem] {
        return [
            SolicitudItem(id: 1, codigo: "SOL-2026-0001", fecha: "02/08/2026", plataforma: "AWS Production", analista: "Juan Asto", estado: "APROBADO"),
            SolicitudItem(id: 2, codigo: "SOL-2026-0002", fecha: "03/08/2026", plataforma: "GitHub Organization", analista: "Juan Asto", estado: "IMPLEMENTADO"),
            SolicitudItem(id: 3, codigo: "SOL-2026-0003", fecha: "05/08/2026", plataforma: "Azure Enterprise", analista: "Pedro Castro", estado: "APROBADO"),
            SolicitudItem(id: 4, codigo: "SOL-2026-0004", fecha: "06/08/2026", plataforma: "VMs On-Premise", analista: "Juan Asto", estado: "RECHAZADO"),
            SolicitudItem(id: 5, codigo: "SOL-2026-0005", fecha: "08/08/2026", plataforma: "AWS Production", analista: "Admin Consego", estado: "IMPLEMENTADO"),
            SolicitudItem(id: 6, codigo: "SOL-2026-0006", fecha: "09/08/2026", plataforma: "Salesforce CRM", analista: "Juan Asto", estado: "EN ANÁLISIS"),
            SolicitudItem(id: 7, codigo: "SOL-2026-0007", fecha: "11/08/2026", plataforma: "SAP ERP Core", analista: "Pedro Castro", estado: "APROBADO"),
            SolicitudItem(id: 8, codigo: "SOL-2026-0008", fecha: "13/08/2026", plataforma: "Oracle DB Cluster", analista: "Juan Asto", estado: "REGISTRADO"),
            SolicitudItem(id: 9, codigo: "SOL-2026-0009", fecha: "15/08/2026", plataforma: "GitHub Organization", analista: "Admin Consego", estado: "IMPLEMENTADO"),
            SolicitudItem(id: 10, codigo: "SOL-2026-0010", fecha: "17/08/2026", plataforma: "Jira Software", analista: "Juan Asto", estado: "EN ANÁLISIS")
        ]
    }
    
    private func datosDashboardPorDefecto() -> DashboardStats {
        return DashboardStats(
            totalSolicitudes: 10,
            solicitudesPendientes: 3,
            solicitudesAprobadas: 3,
            solicitudesImplementadas: 3,
            solicitudesRechazadas: 1,
            totalPlataformasActivas: 7,
            totalUsuariosActivos: 5
        )
    }
}
