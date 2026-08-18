import Foundation

final class LocalUserManager {
    
    static let shared = LocalUserManager()
    
    private let usuariosKey = "consego_usuarios_locales_v1"
    private let sesionKey = "consego_usuario_sesion_actual"
    
    private init() {
        inicializarUsuariosPorDefecto()
    }
    
    private func inicializarUsuariosPorDefecto() {
        if UserDefaults.standard.data(forKey: usuariosKey) == nil {
            let usuariosIniciales: [User] = [
                User(
                    nombre: "Mathias Administrador",
                    username: "admin",
                    email: "admin@consego.com",
                    rol: "Administrador General",
                    estado: "ACTIVO",
                    password: "admin"
                ),
                User(
                    nombre: "Ana Gómez Soto",
                    username: "anagomez",
                    email: "a.gomez@consego.com",
                    rol: "Analista de Seguridad",
                    estado: "ACTIVO",
                    password: "password123"
                ),
                User(
                    nombre: "Carlos Martínez Ruiz",
                    username: "cmartinez",
                    email: "c.martinez@consego.com",
                    rol: "Auditor de Accesos",
                    estado: "ACTIVO",
                    password: "password123"
                ),
                User(
                    nombre: "Lucía Fernández Paz",
                    username: "lfernandez",
                    email: "l.fernandez@consego.com",
                    rol: "Operador de Infraestructura",
                    estado: "INACTIVO",
                    password: "password123"
                ),
                User(
                    nombre: "Diego Valenzuela",
                    username: "dvalenzuela",
                    email: "d.valenzuela@consego.com",
                    rol: "Desarrollador Backend",
                    estado: "ACTIVO",
                    password: "password123"
                )
            ]
            guardarLista(usuariosIniciales)
        }
    }
    
    func obtenerUsuarios() -> [User] {
        guard let data = UserDefaults.standard.data(forKey: usuariosKey),
              let usuarios = try? JSONDecoder().decode([User].self, from: data) else {
            return []
        }
        return usuarios
    }
    
    func agregarUsuario(_ nuevoUsuario: User) {
        var lista = obtenerUsuarios()
        lista.insert(nuevoUsuario, at: 0)
        guardarLista(lista)
    }
    
    func eliminarUsuario(id: UUID) {
        var lista = obtenerUsuarios()
        lista.removeAll { $0.id == id }
        guardarLista(lista)
    }
    
    func actualizarUsuario(_ usuarioActualizado: User) {
        var lista = obtenerUsuarios()
        if let index = lista.firstIndex(where: { $0.id == usuarioActualizado.id }) {
            lista[index] = usuarioActualizado
            guardarLista(lista)
        }
    }
    
    func autenticar(username: String, password: String) -> User? {
        let cleanUsername = username.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let cleanPassword = password.trimmingCharacters(in: .whitespacesAndNewlines)
        
        let usuarios = obtenerUsuarios()
        return usuarios.first { user in
            let userMatch = (user.username.lowercased() == cleanUsername || user.email.lowercased() == cleanUsername)
            let passMatch = (user.password == cleanPassword)
            return userMatch && passMatch
        }
    }
    
    func guardarSesion(usuario: User) {
        if let data = try? JSONEncoder().encode(usuario) {
            UserDefaults.standard.set(data, forKey: sesionKey)
        }
    }
    
    func obtenerUsuarioActual() -> User? {
        guard let data = UserDefaults.standard.data(forKey: sesionKey),
              let user = try? JSONDecoder().decode(User.self, from: data) else {
            return nil
        }
        return user
    }
    
    func cerrarSesion() {
        UserDefaults.standard.removeObject(forKey: sesionKey)
    }
    
    private func guardarLista(_ lista: [User]) {
        if let data = try? JSONEncoder().encode(lista) {
            UserDefaults.standard.set(data, forKey: usuariosKey)
        }
    }
}
