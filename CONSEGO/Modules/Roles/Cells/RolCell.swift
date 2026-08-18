import UIKit

class RolCell: UITableViewCell {
    
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var contentIconView: UIView!
    @IBOutlet weak var iconImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var cantidadLabel: UILabel!
    @IBOutlet weak var arrowImageView: UIImageView!
        
    override func awakeFromNib() {
        super.awakeFromNib()
        setupStyle()
    }
    
    private func setupStyle() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        selectionStyle = .none
                
        cardView.backgroundColor = .white
        cardView.layer.cornerRadius = 14
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOpacity = 0.06
        cardView.layer.shadowOffset = CGSize(width: 0, height: 2)
        cardView.layer.shadowRadius = 4
                
        contentIconView.backgroundColor = UIColor(white: 0.94, alpha: 1.0)
        contentIconView.layer.cornerRadius = 12
        
        nameLabel.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        nameLabel.textColor = UIColor.consegoDarkBlue
        
        descriptionLabel.font = UIFont.systemFont(ofSize: 13, weight: .regular)
        descriptionLabel.textColor = .secondaryLabel
        
        cantidadLabel.font = UIFont.systemFont(ofSize: 12, weight: .semibold)
        cantidadLabel.textAlignment = .center
        cantidadLabel.textColor = UIColor.consegoDarkBlue
        cantidadLabel.backgroundColor = UIColor(white: 0.92, alpha: 1.0)
        cantidadLabel.layer.cornerRadius = 8
        cantidadLabel.layer.masksToBounds = true
        
        arrowImageView.image = UIImage(systemName: "chevron.right")
        arrowImageView.tintColor = .systemGray3
        arrowImageView.isHidden = false
    }
    
    func configure(with rol: Rol) {
        nameLabel.text = rol.name
        descriptionLabel.text = rol.description
        cantidadLabel.text = "  \(rol.cantidad)  "
        
        iconImageView.image = UIImage.systemOrAsset(named: rol.icon)
        iconImageView.tintColor = UIColor.consegoDarkBlue
    }
}
