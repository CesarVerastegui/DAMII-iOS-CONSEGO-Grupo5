import UIKit

final class UsuarioViewController: UIViewController {
    
    @IBOutlet weak var searchBar: UISearchBar!
    @IBOutlet weak var usuariosTableView: UITableView!
    
    private var usuarios: [User] = []
    private var usuariosFiltrados: [User] = []
    private let refreshControl = UIRefreshControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
        setupSearchBar()
        setupNavigationBar()
        cargarUsuarios()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        cargarUsuarios()
    }
    
    private func setupUI() {
        title = "Gestión de Usuarios"
        view.backgroundColor = UIColor.Consego.background
    }
    
    private func setupTableView() {
        usuariosTableView.delegate = self
        usuariosTableView.dataSource = self
        usuariosTableView.backgroundColor = .clear
        usuariosTableView.separatorStyle = .none
        usuariosTableView.rowHeight = 96
        usuariosTableView.estimatedRowHeight = 96
        
        let nib = UINib(nibName: AppConstants.CellIdentifiers.usuarioCell, bundle: nil)
        usuariosTableView.register(nib, forCellReuseIdentifier: AppConstants.CellIdentifiers.usuarioCell)
        
        refreshControl.tintColor = UIColor.Consego.navy
        refreshControl.addTarget(self, action: #selector(recargarDatos), for: .valueChanged)
        usuariosTableView.refreshControl = refreshControl
    }
    
    private func setupSearchBar() {
        searchBar.delegate = self
        searchBar.placeholder = "Buscar por nombre, email o rol..."
        searchBar.backgroundImage = UIImage()
    }
    
    private func setupNavigationBar() {
        let addButton = UIBarButtonItem(
            image: UIImage(systemName: "person.crop.circle.badge.plus"),
            style: .plain,
            target: self,
            action: #selector(agregarUsuarioTapped)
        )
        addButton.tintColor = UIColor.Consego.navy
        navigationItem.rightBarButtonItem = addButton
    }
    
    private func cargarUsuarios() {
        usuarios = LocalUserManager.shared.obtenerUsuarios()
        filtrarUsuarios(con: searchBar.text ?? "")
    }
    
    @objc private func recargarDatos() {
        cargarUsuarios()
        refreshControl.endRefreshing()
    }
    
    private func filtrarUsuarios(con query: String) {
        let cleanQuery = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if cleanQuery.isEmpty {
            usuariosFiltrados = usuarios
        } else {
            usuariosFiltrados = usuarios.filter { user in
                user.nombre.lowercased().contains(cleanQuery) ||
                user.email.lowercased().contains(cleanQuery) ||
                user.rol.lowercased().contains(cleanQuery) ||
                user.username.lowercased().contains(cleanQuery)
            }
        }
        usuariosTableView.reloadData()
    }
    
    @objc private func agregarUsuarioTapped() {
        let alert = UIAlertController(
            title: "Nuevo Usuario",
            message: "Ingresa los datos para registrar el usuario.",
            preferredStyle: .alert
        )
        
        alert.addTextField { tf in
            tf.placeholder = "Nombre y Apellidos"
        }
        alert.addTextField { tf in
            tf.placeholder = "Nombre de usuario"
        }
        alert.addTextField { tf in
            tf.placeholder = "Correo corporativo"
            tf.keyboardType = .emailAddress
        }
        alert.addTextField { tf in
            tf.placeholder = "Rol del usuario"
        }
        
        let guardarAction = UIAlertAction(title: "Guardar", style: .default) { [weak self, weak alert] _ in
            guard let self = self,
                  let textFields = alert?.textFields,
                  let nombre = textFields[0].text?.trimmingCharacters(in: .whitespacesAndNewlines), !nombre.isEmpty,
                  let username = textFields[1].text?.trimmingCharacters(in: .whitespacesAndNewlines), !username.isEmpty,
                  let email = textFields[2].text?.trimmingCharacters(in: .whitespacesAndNewlines), !email.isEmpty,
                  let rol = textFields[3].text?.trimmingCharacters(in: .whitespacesAndNewlines), !rol.isEmpty else {
                return
            }
            
            let nuevoUsuario = User(
                nombre: nombre,
                username: username,
                email: email,
                rol: rol,
                estado: "ACTIVO",
                password: "password123"
            )
            
            LocalUserManager.shared.agregarUsuario(nuevoUsuario)
            self.cargarUsuarios()
        }
        
        alert.addAction(guardarAction)
        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        present(alert, animated: true)
    }
}

extension UsuarioViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return usuariosFiltrados.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: AppConstants.CellIdentifiers.usuarioCell,
            for: indexPath
        ) as? UsuarioCell else {
            return UITableViewCell()
        }
        
        let user = usuariosFiltrados[indexPath.row]
        cell.configure(with: user)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let user = usuariosFiltrados[indexPath.row]
        
        let sheet = UIAlertController(
            title: user.nombre,
            message: "Usuario: @\(user.username)\nCorreo: \(user.email)\nRol: \(user.rol)\nEstado: \(user.estado)",
            preferredStyle: .actionSheet
        )
        
        let toggleStateTitle = (user.estado.uppercased() == "ACTIVO") ? "Desactivar Usuario" : "Activar Usuario"
        let toggleAction = UIAlertAction(title: toggleStateTitle, style: .default) { [weak self] _ in
            var updatedUser = user
            updatedUser.estado = (user.estado.uppercased() == "ACTIVO") ? "INACTIVO" : "ACTIVO"
            LocalUserManager.shared.actualizarUsuario(updatedUser)
            self?.cargarUsuarios()
        }
        
        let eliminarAction = UIAlertAction(title: "Eliminar Usuario", style: .destructive) { [weak self] _ in
            LocalUserManager.shared.eliminarUsuario(id: user.id)
            self?.cargarUsuarios()
        }
        
        sheet.addAction(toggleAction)
        sheet.addAction(eliminarAction)
        sheet.addAction(UIAlertAction(title: "Cerrar", style: .cancel))
        present(sheet, animated: true)
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let user = usuariosFiltrados[indexPath.row]
        
        let deleteAction = UIContextualAction(style: .destructive, title: "Eliminar") { [weak self] _, _, completionHandler in
            LocalUserManager.shared.eliminarUsuario(id: user.id)
            self?.cargarUsuarios()
            completionHandler(true)
        }
        deleteAction.image = UIImage(systemName: "trash.fill")
        deleteAction.backgroundColor = UIColor.Consego.Status.rechazado
        
        return UISwipeActionsConfiguration(actions: [deleteAction])
    }
}

extension UsuarioViewController: UISearchBarDelegate {
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        filtrarUsuarios(con: searchText)
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }
}
