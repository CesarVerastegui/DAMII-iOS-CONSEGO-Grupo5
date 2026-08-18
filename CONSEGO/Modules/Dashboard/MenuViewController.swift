import UIKit

class MenuViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    @IBOutlet weak var tituloLbl: UILabel!
    @IBOutlet weak var subtitLbl: UILabel!
    @IBOutlet weak var leftView: UIView!
    @IBOutlet weak var rightView: UIView!
    @IBOutlet weak var leftTableView: UITableView!
    @IBOutlet weak var rightTableView: UITableView!
    @IBOutlet weak var accesosTableView: UITableView!
    
    private var metrics: [DashboardMetric] = [
        DashboardMetric(title: "Aprobadas", value: "3", iconName: "checkmark.circle.fill", r: 0.18, g: 0.57, b: 0.27),
        DashboardMetric(title: "Plataformas Activas", value: "7", iconName: "cloud.fill", r: 0.60, g: 0.40, b: 0.80),
        DashboardMetric(title: "Rechazadas", value: "1", iconName: "multiply.circle.fill", r: 0.73, g: 0.22, b: 0.22),
        DashboardMetric(title: "Implementadas", value: "3", iconName: "checkmark.circle", r: 0.20, g: 0.60, b: 0.60),
        DashboardMetric(title: "Usuarios Activos", value: "5", iconName: "person.2.fill", r: 0.17, g: 0.24, b: 0.31),
        DashboardMetric(title: "Tasa de Éxito", value: "60%", iconName: "chart.bar.fill", r: 0.93, g: 0.51, b: 0.16)
    ]
    
    var leftMetrics: [DashboardMetric] { Array(metrics.prefix(3)) }
    var rightMetrics: [DashboardMetric] { Array(metrics.suffix(3)) }
    
    let accesosRapidos: [AccesoRapidoItem] = [
        AccesoRapidoItem(title: "Ver Solicitudes", iconName: "doc.text"),
        AccesoRapidoItem(title: "Gestionar Usuarios", iconName: "person.2"),
        AccesoRapidoItem(title: "Gestionar Roles", iconName: "shield"),
        AccesoRapidoItem(title: "Gestionar Plataformas", iconName: "server.rack")
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTables()
        cargarMetricasDesdeAPI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        cargarMetricasDesdeAPI()
    }
    
    private func cargarMetricasDesdeAPI() {
        APIService.shared.obtenerDashboardStats { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success(let stats):
                self.metrics = [
                    DashboardMetric(title: "Aprobadas", value: "\(stats.solicitudesAprobadas)", iconName: "checkmark.circle.fill", r: 0.18, g: 0.57, b: 0.27),
                    DashboardMetric(title: "Plataformas Activas", value: "\(stats.totalPlataformasActivas)", iconName: "cloud.fill", r: 0.60, g: 0.40, b: 0.80),
                    DashboardMetric(title: "Rechazadas", value: "\(stats.solicitudesRechazadas)", iconName: "multiply.circle.fill", r: 0.73, g: 0.22, b: 0.22),
                    DashboardMetric(title: "Implementadas", value: "\(stats.solicitudesImplementadas)", iconName: "checkmark.circle", r: 0.20, g: 0.60, b: 0.60),
                    DashboardMetric(title: "Usuarios Activos", value: "\(stats.totalUsuariosActivos)", iconName: "person.2.fill", r: 0.17, g: 0.24, b: 0.31),
                    DashboardMetric(title: "Tasa de Éxito", value: stats.tasaExito, iconName: "chart.bar.fill", r: 0.93, g: 0.51, b: 0.16)
                ]
                self.leftTableView?.reloadData()
                self.rightTableView?.reloadData()
            case .failure:
                break
            }
        }
    }
    
    private func setupUI() {
        title = "CONSEGO"
        view.backgroundColor = UIColor.consegoBackground
        
        let logoutButton = UIBarButtonItem(
            image: UIImage(systemName: "rectangle.portrait.and.arrow.right"),
            style: .plain,
            target: self,
            action: #selector(logoutTapped)
        )
        logoutButton.tintColor = UIColor.consegoDarkBlue
        navigationItem.rightBarButtonItem = logoutButton
        
        tituloLbl?.text = "Panel Principal"
        tituloLbl?.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        tituloLbl?.textColor = UIColor.consegoDarkBlue
        
        subtitLbl?.text = "Accesos Rápidos"
        subtitLbl?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        subtitLbl?.textColor = UIColor.consegoDarkBlue
        
        leftView?.backgroundColor = .clear
        rightView?.backgroundColor = .clear
    }
    
    private func setupTables() {
        [leftTableView, rightTableView].forEach { tableView in
            tableView?.dataSource = self
            tableView?.delegate = self
            tableView?.register(
                UINib(nibName: AppConstants.CellIdentifiers.dashboardCell, bundle: nil),
                forCellReuseIdentifier: AppConstants.CellIdentifiers.dashboardCell
            )
            tableView?.isScrollEnabled = false
            tableView?.separatorStyle = .none
            tableView?.backgroundColor = .clear
        }
        
        accesosTableView?.dataSource = self
        accesosTableView?.delegate = self
        accesosTableView?.register(
            UINib(nibName: AppConstants.CellIdentifiers.accesoRapidoCell, bundle: nil),
            forCellReuseIdentifier: AppConstants.CellIdentifiers.accesoRapidoCell
        )
        accesosTableView?.isScrollEnabled = false
        accesosTableView?.backgroundColor = .white
        accesosTableView?.layer.cornerRadius = 14
        accesosTableView?.layer.shadowColor = UIColor.black.cgColor
        accesosTableView?.layer.shadowOpacity = 0.05
        accesosTableView?.layer.shadowOffset = CGSize(width: 0, height: 2)
        accesosTableView?.layer.shadowRadius = 4
    }
    
    @IBAction func logoutButtonTapped(_ sender: Any) {
        logoutTapped()
    }
    
    @objc private func logoutTapped() {
        let alerta = UIAlertController(
            title: "Cerrar Sesión",
            message: "¿Estás seguro de que deseas cerrar sesión?",
            preferredStyle: .alert
        )
        alerta.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        alerta.addAction(UIAlertAction(title: "Sí, cerrar sesión", style: .destructive) { [weak self] _ in
            LocalUserManager.shared.cerrarSesion()
            self?.dismiss(animated: true, completion: nil)
        })
        present(alerta, animated: true)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == leftTableView { return leftMetrics.count }
        if tableView == rightTableView { return rightMetrics.count }
        return accesosRapidos.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == leftTableView || tableView == rightTableView {
            guard let cell = tableView.dequeueReusableCell(
                withIdentifier: AppConstants.CellIdentifiers.dashboardCell,
                for: indexPath
            ) as? DashboardTableViewCell else {
                return UITableViewCell()
            }
            let metric = (tableView == leftTableView) ? leftMetrics[indexPath.row] : rightMetrics[indexPath.row]
            cell.configure(with: metric)
            return cell
        } else {
            guard let cell = tableView.dequeueReusableCell(
                withIdentifier: AppConstants.CellIdentifiers.accesoRapidoCell,
                for: indexPath
            ) as? AccesoRapidoTableViewCell else {
                return UITableViewCell()
            }
            cell.configure(with: accesosRapidos[indexPath.row])
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == leftTableView || tableView == rightTableView { return 138 }
        return 56
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard tableView == accesosTableView else { return }
        tableView.deselectRow(at: indexPath, animated: true)
        
        let acceso = accesosRapidos[indexPath.row]
        let storyboard = UIStoryboard(name: AppConstants.Storyboard.main, bundle: nil)
        
        switch acceso.title {
        case "Ver Solicitudes":
            if let vc = storyboard.instantiateViewController(withIdentifier: AppConstants.Storyboard.Identifiers.solicitudesVC) as? SolicitudesViewController {
                navigateTo(vc)
            }
        case "Gestionar Plataformas":
            if let vc = storyboard.instantiateViewController(withIdentifier: AppConstants.Storyboard.Identifiers.plataformaVC) as? PlataformaViewController {
                navigateTo(vc)
            }
        case "Gestionar Roles":
            if let vc = storyboard.instantiateViewController(withIdentifier: AppConstants.Storyboard.Identifiers.rolVC) as? RolViewController {
                navigateTo(vc)
            }
        case "Gestionar Usuarios":
            if let vc = storyboard.instantiateViewController(withIdentifier: AppConstants.Storyboard.Identifiers.usuarioVC) as? UsuarioViewController {
                navigateTo(vc)
            }
        default:
            break
        }
    }
}
