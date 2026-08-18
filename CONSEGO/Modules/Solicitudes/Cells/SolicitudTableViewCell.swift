import UIKit

class SolicitudTableViewCell: UITableViewCell {
    
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var estadoLbl: UILabel!
    
    @IBOutlet weak var codigoTitleLbl: UILabel!
    @IBOutlet weak var codigoValueLbl: UILabel!
    
    @IBOutlet weak var fechaTitleLbl: UILabel!
    @IBOutlet weak var fechaValueLbl: UILabel!
    
    @IBOutlet weak var plataformaTitleLbl: UILabel!
    @IBOutlet weak var plataformaValueLbl: UILabel!
    
    @IBOutlet weak var analistaTitleLbl: UILabel!
    @IBOutlet weak var analistaValueLbl: UILabel!
    
    @IBOutlet weak var verBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupStyle()
    }

    private func setupStyle() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        selectionStyle = .none
        
        cardView?.backgroundColor = .white
        cardView?.layer.cornerRadius = 14
        cardView?.layer.shadowColor = UIColor.black.cgColor
        cardView?.layer.shadowOpacity = 0.06
        cardView?.layer.shadowOffset = CGSize(width: 0, height: 2)
        cardView?.layer.shadowRadius = 4
        
        codigoTitleLbl?.text = "CÓDIGO"
        codigoTitleLbl?.textColor = .secondaryLabel
        codigoTitleLbl?.font = UIFont.systemFont(ofSize: 11, weight: .bold)
        
        codigoValueLbl?.font = UIFont.systemFont(ofSize: 15, weight: .bold)
        codigoValueLbl?.textColor = UIColor.consegoNavy
        
        fechaTitleLbl?.text = "Fecha:"
        fechaTitleLbl?.textColor = .secondaryLabel
        fechaTitleLbl?.font = UIFont.systemFont(ofSize: 13, weight: .medium)
        fechaValueLbl?.font = UIFont.systemFont(ofSize: 13, weight: .regular)
        fechaValueLbl?.textColor = UIColor.consegoDarkBlue
        
        plataformaTitleLbl?.text = "Plataforma:"
        plataformaTitleLbl?.textColor = .secondaryLabel
        plataformaTitleLbl?.font = UIFont.systemFont(ofSize: 13, weight: .medium)
        plataformaValueLbl?.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        plataformaValueLbl?.textColor = UIColor.consegoDarkBlue
        
        analistaTitleLbl?.text = "Analista:"
        analistaTitleLbl?.textColor = .secondaryLabel
        analistaTitleLbl?.font = UIFont.systemFont(ofSize: 13, weight: .medium)
        analistaValueLbl?.font = UIFont.systemFont(ofSize: 13, weight: .regular)
        analistaValueLbl?.textColor = UIColor.consegoDarkBlue
        
        verBtn?.setTitle("Ver detalles", for: .normal)
        verBtn?.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        verBtn?.layer.cornerRadius = 8
        verBtn?.layer.borderWidth = 1.0
        verBtn?.layer.borderColor = UIColor.consegoNavy.cgColor
        verBtn?.setTitleColor(UIColor.consegoNavy, for: .normal)
        verBtn?.tintColor = UIColor.consegoNavy
        
        estadoLbl?.layer.masksToBounds = true
        estadoLbl?.layer.cornerRadius = 8
        estadoLbl?.textAlignment = .center
        estadoLbl?.font = UIFont.systemFont(ofSize: 12, weight: .bold)
    }

    func configure(with solicitud: SolicitudItem) {
        codigoValueLbl?.text = solicitud.codigo
        fechaValueLbl?.text = solicitud.fecha
        plataformaValueLbl?.text = solicitud.plataforma
        analistaValueLbl?.text = solicitud.analista.isEmpty ? "-" : solicitud.analista
        
        estadoLbl?.text = "  \(solicitud.estado.uppercased())  "
        
        switch solicitud.estado.uppercased() {
        case "APROBADO":
            estadoLbl?.textColor = UIColor.Status.greenText
            estadoLbl?.backgroundColor = UIColor.Status.greenBackground
        case "RECHAZADO":
            estadoLbl?.textColor = UIColor.Status.redText
            estadoLbl?.backgroundColor = UIColor.Status.redBackground
        case "IMPLEMENTADO", "IMPLEMENTANDO":
            estadoLbl?.textColor = UIColor.Status.blueText
            estadoLbl?.backgroundColor = UIColor.Status.blueBackground
        default:
            estadoLbl?.textColor = UIColor.Status.grayText
            estadoLbl?.backgroundColor = UIColor.Status.grayBackground
        }
    }
}
