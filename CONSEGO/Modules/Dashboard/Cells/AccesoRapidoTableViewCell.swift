import UIKit

class AccesoRapidoTableViewCell: UITableViewCell {

    @IBOutlet weak var iconImg: UIImageView!
    @IBOutlet weak var tituloLbl: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        setupStyle()
    }

    private func setupStyle() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        selectionStyle = .default
        
        tituloLbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        tituloLbl.textColor = UIColor.consegoDarkBlue
        
        iconImg.contentMode = .scaleAspectFit
        iconImg.tintColor = UIColor.consegoDarkBlue
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func configure(with acceso: AccesoRapidoItem) {
        tituloLbl.text = acceso.title
        iconImg.image = UIImage.systemOrAsset(named: acceso.iconName)
    }
}
