import UIKit

final class LoginViewController: UIViewController {

    @IBOutlet weak var logoImg: UIImageView!
    @IBOutlet weak var tituloLbl: UILabel!
    @IBOutlet weak var subtitLbl: UILabel!
    @IBOutlet weak var usuarioLbl: UILabel!
    @IBOutlet weak var usuarioTxt: UITextField!
    @IBOutlet weak var passwordLbl: UILabel!
    @IBOutlet weak var passwordTxt: UITextField!
    @IBOutlet weak var loginBtn: UIButton!
    @IBOutlet weak var terminosLbl: UILabel!
    @IBOutlet weak var cuadroVw: UIView!
    
    private var isPasswordVisible = false
    private let togglePasswordButton = UIButton(type: .custom)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupPasswordToggle()
        setupKeyboardDismiss()
    }
    
    @IBAction func loginButtonTapped(_ sender: Any) {
        realizarLogin()
    }
    
    private func realizarLogin() {
        let username = usuarioTxt.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let password = passwordTxt.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        
        if username.isEmpty {
            mostrarAlerta(titulo: "Campo requerido", mensaje: "Por favor, ingresa tu usuario o correo.")
            usuarioTxt.becomeFirstResponder()
            return
        }
        
        if password.isEmpty {
            mostrarAlerta(titulo: "Campo requerido", mensaje: "Por favor, ingresa tu contraseña.")
            passwordTxt.becomeFirstResponder()
            return
        }
        
        if password.count < 4 {
            mostrarAlerta(titulo: "Contraseña muy corta", mensaje: "La contraseña debe tener al menos 4 caracteres.")
            return
        }
        
        if let usuarioAutenticado = LocalUserManager.shared.autenticar(username: username, password: password) {
            LocalUserManager.shared.guardarSesion(usuario: usuarioAutenticado)
            navegarAlMenuPrincipal()
        } else if (username.lowercased() == "admin" || username.lowercased() == "admin@consego.com") && (password == "123456" || password == "admin") {
            let adminUser = User(
                nombre: "Administrador General",
                username: "admin",
                email: "admin@consego.com",
                rol: "Administrador General",
                estado: "ACTIVO"
            )
            LocalUserManager.shared.guardarSesion(usuario: adminUser)
            navegarAlMenuPrincipal()
        } else {
            mostrarAlerta(
                titulo: "Acceso Denegado",
                mensaje: "El usuario o la contraseña no son correctos."
            )
        }
    }
    
    private func navegarAlMenuPrincipal() {
        let storyboard = UIStoryboard(name: AppConstants.Storyboard.main, bundle: nil)
        guard let menuVC = storyboard.instantiateViewController(withIdentifier: AppConstants.Storyboard.Identifiers.menuVC) as? MenuViewController else {
            return
        }
        
        let navController = UINavigationController(rootViewController: menuVC)
        navController.modalPresentationStyle = .fullScreen
        
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .white
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor.Consego.darkBlue,
            .font: UIFont.systemFont(ofSize: 18, weight: .bold)
        ]
        appearance.shadowColor = UIColor(white: 0.9, alpha: 1.0)
        
        navController.navigationBar.standardAppearance = appearance
        navController.navigationBar.scrollEdgeAppearance = appearance
        navController.navigationBar.compactAppearance = appearance
        navController.navigationBar.tintColor = UIColor.Consego.darkBlue
        
        present(navController, animated: true) { [weak self] in
            self?.passwordTxt.text = ""
        }
    }
    
    private func setupUI() {
        view.backgroundColor = UIColor.Consego.background
        
        cuadroVw.backgroundColor = .white
        cuadroVw.layer.cornerRadius = 16.0
        cuadroVw.layer.shadowColor = UIColor.black.cgColor
        cuadroVw.layer.shadowOffset = CGSize(width: 0, height: 4)
        cuadroVw.layer.shadowOpacity = 0.08
        cuadroVw.layer.shadowRadius = 12.0
        
        logoImg.image = UIImage.systemOrAsset(named: "Logo_Consego")
        logoImg.contentMode = .scaleAspectFit
        
        tituloLbl.text = "Bienvenido a\nCONSEGO"
        tituloLbl.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        tituloLbl.textColor = UIColor.Consego.darkBlue
        tituloLbl.textAlignment = .center
        tituloLbl.numberOfLines = 2
        
        subtitLbl.text = "Gestión y Gobernanza de Accesos"
        subtitLbl.font = UIFont.systemFont(ofSize: 15, weight: .regular)
        subtitLbl.textColor = .secondaryLabel
        subtitLbl.textAlignment = .center
        
        usuarioLbl.text = "Usuario o Correo"
        usuarioLbl.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        usuarioLbl.textColor = UIColor.Consego.darkBlue
        
        usuarioTxt.placeholder = "Ingresa tu usuario (ej. admin)"
        usuarioTxt.borderStyle = .roundedRect
        usuarioTxt.font = UIFont.systemFont(ofSize: 15)
        usuarioTxt.autocorrectionType = .no
        usuarioTxt.autocapitalizationType = .none
        usuarioTxt.text = "admin"
        
        passwordLbl.text = "Contraseña"
        passwordLbl.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        passwordLbl.textColor = UIColor.Consego.darkBlue
        
        passwordTxt.placeholder = "Ingresa tu contraseña"
        passwordTxt.borderStyle = .roundedRect
        passwordTxt.font = UIFont.systemFont(ofSize: 15)
        passwordTxt.isSecureTextEntry = true
        passwordTxt.text = "admin"
        
        loginBtn.setTitle("Iniciar Sesión", for: .normal)
        loginBtn.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        loginBtn.backgroundColor = UIColor.Consego.navy
        loginBtn.setTitleColor(.white, for: .normal)
        loginBtn.layer.cornerRadius = 10.0
        
        terminosLbl.text = "Al continuar, aceptas nuestros términos de servicio y política de privacidad."
        terminosLbl.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        terminosLbl.textColor = .secondaryLabel
        terminosLbl.textAlignment = .center
        terminosLbl.numberOfLines = 2
    }
    
    private func setupPasswordToggle() {
        togglePasswordButton.setImage(UIImage(systemName: "eye.slash.fill"), for: .normal)
        togglePasswordButton.tintColor = .secondaryLabel
        togglePasswordButton.frame = CGRect(x: 0, y: 0, width: 34, height: 30)
        togglePasswordButton.addTarget(self, action: #selector(togglePasswordVisibility), for: .touchUpInside)
        
        let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 42, height: 30))
        containerView.addSubview(togglePasswordButton)
        
        passwordTxt.rightView = containerView
        passwordTxt.rightViewMode = .always
    }
    
    @objc private func togglePasswordVisibility() {
        isPasswordVisible.toggle()
        passwordTxt.isSecureTextEntry = !isPasswordVisible
        let iconName = isPasswordVisible ? "eye.fill" : "eye.slash.fill"
        togglePasswordButton.setImage(UIImage(systemName: iconName), for: .normal)
    }
    
    private func setupKeyboardDismiss() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
    
    private func mostrarAlerta(titulo: String, mensaje: String) {
        let alert = UIAlertController(title: titulo, message: mensaje, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Aceptar", style: .default))
        present(alert, animated: true)
    }
}
