import UIKit

final class UsuarioCell: UITableViewCell {
    
    // MARK: - IBOutlets
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var contentIconView: UIView!
    @IBOutlet weak var avatarImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var emailLabel: UILabel!
    @IBOutlet weak var rolLabel: UILabel!
    @IBOutlet weak var stateBadgeView: UIView!
    @IBOutlet weak var stateLabel: UILabel!
    
    // MARK: - Ciclo de Vida
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }
    
    private func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        // Estilo de la tarjeta
        cardView.backgroundColor = .white
        cardView.layer.cornerRadius = 14
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOpacity = 0.06
        cardView.layer.shadowOffset = CGSize(width: 0, height: 3)
        cardView.layer.shadowRadius = 8
        cardView.layer.borderWidth = 1
        cardView.layer.borderColor = UIColor(white: 0.92, alpha: 1.0).cgColor
        
        // Contenedor del avatar
        contentIconView.layer.cornerRadius = contentIconView.frame.height / 2
        contentIconView.layer.masksToBounds = true
        contentIconView.backgroundColor = UIColor.Consego.darkBlue.withAlphaComponent(0.1)
        
        avatarImageView.tintColor = UIColor.Consego.darkBlue
        
        // Badge de estado
        stateBadgeView.layer.cornerRadius = 6
        stateBadgeView.layer.masksToBounds = true
    }
    
    // MARK: - Configuración de Datos
    func configure(with user: User) {
        nameLabel.text = user.nombre
        emailLabel.text = user.email
        rolLabel.text = "• \(user.rol)"
        stateLabel.text = user.estado.uppercased()
        
        // Asignar icono de avatar según el rol
        if user.rol.lowercased().contains("admin") {
            avatarImageView.image = UIImage(systemName: "person.crop.circle.badge.fill") ?? UIImage(systemName: "person.circle.fill")
        } else {
            avatarImageView.image = UIImage(systemName: "person.crop.circle.fill")
        }
        
        // Estilo del badge de estado
        if user.estado.uppercased() == "ACTIVO" {
            stateBadgeView.backgroundColor = UIColor.Consego.Status.aprobado.withAlphaComponent(0.15)
            stateLabel.textColor = UIColor.Consego.Status.aprobado
        } else {
            stateBadgeView.backgroundColor = UIColor.Consego.Status.rechazado.withAlphaComponent(0.15)
            stateLabel.textColor = UIColor.Consego.Status.rechazado
        }
    }
}
