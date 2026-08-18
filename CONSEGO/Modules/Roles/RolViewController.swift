import UIKit

class RolViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, UISearchBarDelegate {
    
    @IBOutlet weak var rolesTableView: UITableView!
    @IBOutlet weak var titleLabel: UILabel?
    @IBOutlet weak var searchBar: UISearchBar!
    
    private var todosLosRoles: [Rol] = []
    private var rolesFiltrados: [Rol] = []
    private let refreshControl = UIRefreshControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
        cargarDatosDesdeAPI()
    }
    
    private func setupUI() {
        title = "Roles"
        view.backgroundColor = UIColor.Consego.background
        
        searchBar?.placeholder = "Buscar roles..."
        searchBar?.delegate = self
        searchBar?.searchBarStyle = .minimal
        
        titleLabel?.text = "Roles del Sistema"
        titleLabel?.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        titleLabel?.textColor = UIColor.Consego.darkBlue
    }
    
    private func setupTableView() {
        rolesTableView?.dataSource = self
        rolesTableView?.delegate = self
        rolesTableView?.rowHeight = 90
        rolesTableView?.separatorStyle = .none
        rolesTableView?.backgroundColor = .clear
        rolesTableView?.register(
            UINib(nibName: AppConstants.CellIdentifiers.rolCell, bundle: nil),
            forCellReuseIdentifier: AppConstants.CellIdentifiers.rolCell
        )
        
        refreshControl.tintColor = UIColor.Consego.navy
        refreshControl.addTarget(self, action: #selector(recargarDesdeAPI), for: .valueChanged)
        rolesTableView?.refreshControl = refreshControl
    }
    
    private func cargarDatosDesdeAPI() {
        APIService.shared.obtenerRoles { [weak self] result in
            guard let self = self else { return }
            self.refreshControl.endRefreshing()
            
            switch result {
            case .success(let roles):
                self.todosLosRoles = roles
                self.filtrarRoles(con: self.searchBar?.text ?? "")
            case .failure:
                break
            }
        }
    }
    
    @objc private func recargarDesdeAPI() {
        cargarDatosDesdeAPI()
    }
    
    private func filtrarRoles(con query: String) {
        let cleanQuery = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if cleanQuery.isEmpty {
            rolesFiltrados = todosLosRoles
        } else {
            rolesFiltrados = todosLosRoles.filter {
                $0.name.lowercased().contains(cleanQuery) ||
                $0.description.lowercased().contains(cleanQuery) ||
                $0.cantidad.lowercased().contains(cleanQuery)
            }
        }
        rolesTableView?.reloadData()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return rolesFiltrados.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: AppConstants.CellIdentifiers.rolCell,
            for: indexPath
        ) as? RolCell else {
            return UITableViewCell()
        }
        
        let rol = rolesFiltrados[indexPath.row]
        cell.configure(with: rol)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    func searchBar(_ searchBar: UISearchBar, textDidChange texto: String) {
        filtrarRoles(con: texto)
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }
}
