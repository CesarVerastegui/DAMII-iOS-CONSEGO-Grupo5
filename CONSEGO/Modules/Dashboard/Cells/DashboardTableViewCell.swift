import UIKit

class DashboardTableViewCell: UITableViewCell {

    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var iconImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var valueLabel: UILabel!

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
        cardView?.layer.shadowOpacity = 0.05
        cardView?.layer.shadowOffset = CGSize(width: 0, height: 2)
        cardView?.layer.shadowRadius = 4
        cardView?.layer.borderWidth = 1.0
        cardView?.layer.borderColor = UIColor(white: 0.92, alpha: 1.0).cgColor
        
        titleLabel?.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        titleLabel?.textColor = .secondaryLabel
        titleLabel?.textAlignment = .center
        titleLabel?.numberOfLines = 2
        
        valueLabel?.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        valueLabel?.textColor = UIColor.consegoDarkBlue
        valueLabel?.textAlignment = .center
        
        iconImageView?.contentMode = .scaleAspectFit
    }

    func configure(with metric: DashboardMetric) {
        titleLabel?.text = metric.title
        valueLabel?.text = metric.value
        
        iconImageView?.image = UIImage.systemOrAsset(named: metric.iconName)
        iconImageView?.tintColor = metric.color
    }
}
