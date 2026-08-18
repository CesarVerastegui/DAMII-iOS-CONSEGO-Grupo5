import UIKit

class PlataformaCell: UITableViewCell {

    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var contentIconView: UIView!
    @IBOutlet weak var iconImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var stateLabel: UILabel!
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

        stateLabel.layer.cornerRadius = 8
        stateLabel.layer.masksToBounds = true
        stateLabel.textAlignment = .center
        stateLabel.font = UIFont.systemFont(ofSize: 12, weight: .semibold)
    }

    func configure(with plataforma: Plataforma) {
        nameLabel.text = plataforma.name
        descriptionLabel.text = plataforma.description
        stateLabel.text = "  \(plataforma.state)  "
        
        iconImageView.image = UIImage.systemOrAsset(named: plataforma.icon)
        iconImageView.tintColor = UIColor.consegoDarkBlue

        arrowImageView.image = UIImage(systemName: "chevron.right")
        arrowImageView.tintColor = .systemGray3
        arrowImageView.isHidden = false

        switch plataforma.state.lowercased() {
        case "activa":
            stateLabel.textColor = UIColor.Status.greenText
            stateLabel.backgroundColor = UIColor.Status.greenBackground
        case "inactiva":
            stateLabel.textColor = UIColor.Status.redText
            stateLabel.backgroundColor = UIColor.Status.redBackground
        case "mantenimiento":
            stateLabel.textColor = UIColor.Status.orangeText
            stateLabel.backgroundColor = UIColor.Status.orangeBackground
        default:
            stateLabel.textColor = UIColor.Status.grayText
            stateLabel.backgroundColor = UIColor.Status.grayBackground
        }
    }
}
