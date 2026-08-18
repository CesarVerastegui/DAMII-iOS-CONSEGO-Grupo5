import UIKit

class SolicitudesViewController: UIViewController, UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate {

    @IBOutlet weak var tituloLbl: UILabel!
    @IBOutlet weak var solicitudTableView: UITableView!
    @IBOutlet weak var buscadorTxt: UITextField!

    private var todasLasSolicitudes: [SolicitudItem] = []
    private var filteredSolicitudes: [SolicitudItem] = []
    private let refreshControl = UIRefreshControl()

    override func viewDidLoad() {
        super.viewDidLoad()
        configurarUI()
        registrarCeldas()
        cargarDatosDesdeAPI()
    }

    @IBAction func backButtonTapped(_ sender: Any) {
        if let nav = navigationController, nav.viewControllers.count > 1 {
            nav.popViewController(animated: true)
        } else {
            dismiss(animated: true, completion: nil)
        }
    }

    private func configurarUI() {
        title = "Solicitudes"
        view.backgroundColor = UIColor.Consego.background

        tituloLbl?.text = "Listado de Solicitudes"
        tituloLbl?.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        tituloLbl?.textColor = UIColor.Consego.darkBlue

        buscadorTxt?.placeholder = "Buscar por código, plataforma o analista..."
        buscadorTxt?.borderStyle = .roundedRect
        buscadorTxt?.backgroundColor = .white
        buscadorTxt?.delegate = self
        buscadorTxt?.addTarget(self, action: #selector(buscadorTextoCambio(_:)), for: .editingChanged)

        solicitudTableView?.dataSource = self
        solicitudTableView?.delegate = self
        solicitudTableView?.separatorStyle = .none
        solicitudTableView?.backgroundColor = .clear
        
        refreshControl.tintColor = UIColor.Consego.navy
        refreshControl.addTarget(self, action: #selector(recargarDesdeAPI), for: .valueChanged)
        solicitudTableView?.refreshControl = refreshControl
    }

    private func registrarCeldas() {
        solicitudTableView?.register(
            UINib(nibName: AppConstants.CellIdentifiers.solicitudCell, bundle: nil),
            forCellReuseIdentifier: AppConstants.CellIdentifiers.solicitudCell
        )
    }

    private func cargarDatosDesdeAPI() {
        APIService.shared.obtenerSolicitudes { [weak self] result in
            guard let self = self else { return }
            self.refreshControl.endRefreshing()
            
            switch result {
            case .success(let solicitudes):
                self.todasLasSolicitudes = solicitudes
                self.filtrarSolicitudes(con: self.buscadorTxt?.text ?? "")
            case .failure:
                break
            }
        }
    }

    @objc private func recargarDesdeAPI() {
        cargarDatosDesdeAPI()
    }

    @objc private func buscadorTextoCambio(_ textField: UITextField) {
        filtrarSolicitudes(con: textField.text ?? "")
    }
    
    private func filtrarSolicitudes(con query: String) {
        let cleanQuery = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if cleanQuery.isEmpty {
            filteredSolicitudes = todasLasSolicitudes
        } else {
            filteredSolicitudes = todasLasSolicitudes.filter {
                $0.codigo.lowercased().contains(cleanQuery) ||
                $0.plataforma.lowercased().contains(cleanQuery) ||
                $0.analista.lowercased().contains(cleanQuery) ||
                $0.estado.lowercased().contains(cleanQuery)
            }
        }
        solicitudTableView?.reloadData()
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredSolicitudes.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: AppConstants.CellIdentifiers.solicitudCell,
            for: indexPath
        ) as? SolicitudTableViewCell else {
            return UITableViewCell()
        }
        
        let solicitud = filteredSolicitudes[indexPath.row]
        cell.configure(with: solicitud)
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 190
    }
}
