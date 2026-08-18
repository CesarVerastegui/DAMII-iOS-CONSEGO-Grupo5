import UIKit

class PlataformaViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, UISearchBarDelegate {
    
    @IBOutlet weak var accountTableView: UITableView!
    @IBOutlet weak var titleLabel: UILabel?
    @IBOutlet weak var searchBar: UISearchBar!
    
    private var todasLasPlataformas: [Plataforma] = []
    private var plataformasFiltradas: [Plataforma] = []
    private let refreshControl = UIRefreshControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
        cargarDatosDesdeAPI()
    }
    
    private func setupUI() {
        title = "Plataformas"
        view.backgroundColor = UIColor.Consego.background
        
        searchBar?.placeholder = "Buscar plataformas..."
        searchBar?.delegate = self
        searchBar?.searchBarStyle = .minimal
        
        titleLabel?.text = "Plataformas Corporativas"
        titleLabel?.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        titleLabel?.textColor = UIColor.Consego.darkBlue
    }
    
    private func setupTableView() {
        accountTableView?.dataSource = self
        accountTableView?.delegate = self
        accountTableView?.rowHeight = 100
        accountTableView?.separatorStyle = .none
        accountTableView?.backgroundColor = .clear
        accountTableView?.register(
            UINib(nibName: AppConstants.CellIdentifiers.plataformaCell, bundle: nil),
            forCellReuseIdentifier: AppConstants.CellIdentifiers.plataformaCell
        )
        
        refreshControl.tintColor = UIColor.Consego.navy
        refreshControl.addTarget(self, action: #selector(recargarDesdeAPI), for: .valueChanged)
        accountTableView?.refreshControl = refreshControl
    }
    
    private func cargarDatosDesdeAPI() {
        APIService.shared.obtenerPlataformas { [weak self] result in
            guard let self = self else { return }
            self.refreshControl.endRefreshing()
            
            switch result {
            case .success(let plataformas):
                self.todasLasPlataformas = plataformas
                self.filtrarPlataformas(con: self.searchBar?.text ?? "")
            case .failure:
                break
            }
        }
    }
    
    @objc private func recargarDesdeAPI() {
        cargarDatosDesdeAPI()
    }
    
    private func filtrarPlataformas(con query: String) {
        let cleanQuery = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if cleanQuery.isEmpty {
            plataformasFiltradas = todasLasPlataformas
        } else {
            plataformasFiltradas = todasLasPlataformas.filter {
                $0.name.lowercased().contains(cleanQuery) ||
                $0.description.lowercased().contains(cleanQuery) ||
                $0.type.lowercased().contains(cleanQuery) ||
                $0.state.lowercased().contains(cleanQuery)
            }
        }
        accountTableView?.reloadData()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return plataformasFiltradas.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: AppConstants.CellIdentifiers.plataformaCell,
            for: indexPath
        ) as? PlataformaCell else {
            return UITableViewCell()
        }
        
        let p = plataformasFiltradas[indexPath.row]
        cell.configure(with: p)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
        
    func searchBar(_ searchBar: UISearchBar, textDidChange texto: String) {
        filtrarPlataformas(con: texto)
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }
}
