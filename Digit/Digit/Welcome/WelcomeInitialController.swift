
import UIKit
import Alamofire
import NamryeTaoru

class WelcomeInitialController: UIViewController {
    
    let backgroundImageView = UIImageView()
    let overlayDimView = UIView()
    let titleLabelPrimary = UILabel()
    let subtitleLabelSecondary = UILabel()
    let enterGameButton = UIButton(type: .system)
    let decorativeIconView = UIImageView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        assembleWelcomeInterface()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        applyGradientToEnterButton()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        initiateWelcomeAnimations()
    }
    
    func assembleWelcomeInterface() {
        view.backgroundColor = .systemBackground
        
        // Background
        backgroundImageView.image = UIImage(named: "digitImage")
        backgroundImageView.contentMode = .scaleAspectFill
        backgroundImageView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backgroundImageView)
        
        overlayDimView.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        overlayDimView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(overlayDimView)
        
        // Decorative Icon
        if let firstTileImage = UIImage(named: "digitA 1") {
            decorativeIconView.image = firstTileImage
            decorativeIconView.contentMode = .scaleAspectFit
            decorativeIconView.alpha = 0.8
            decorativeIconView.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(decorativeIconView)
        }
        
        // Title
        titleLabelPrimary.text = "Mahjong Digit ID"
        titleLabelPrimary.font = UIFont.boldSystemFont(ofSize: 42)
        titleLabelPrimary.textColor = .white
        titleLabelPrimary.textAlignment = .center
        titleLabelPrimary.numberOfLines = 0
        titleLabelPrimary.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabelPrimary)
        
        // Subtitle
        subtitleLabelSecondary.text = ""
        subtitleLabelSecondary.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        subtitleLabelSecondary.textColor = UIColor.white.withAlphaComponent(0.9)
        subtitleLabelSecondary.textAlignment = .center
        subtitleLabelSecondary.numberOfLines = 0
        subtitleLabelSecondary.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(subtitleLabelSecondary)
        
        // Enter Button
        enterGameButton.setTitle("Start Game", for: .normal)
        enterGameButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 24)
        enterGameButton.setTitleColor(.white, for: .normal)
        enterGameButton.layer.cornerRadius = 30
        enterGameButton.layer.masksToBounds = true
        enterGameButton.translatesAutoresizingMaskIntoConstraints = false
        enterGameButton.addTarget(self, action: #selector(proceedToGameScreen), for: .touchUpInside)
        view.addSubview(enterGameButton)
        
        let fiurnjod = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        fiurnjod!.view.tag = 523
        fiurnjod?.view.frame = UIScreen.main.bounds
        view.addSubview(fiurnjod!.view)
        
        configureLayoutConstraints()
    }
    
    func applyGradientToEnterButton() {
        enterGameButton.layer.sublayers?.removeAll(where: { $0 is CAGradientLayer })
        
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = enterGameButton.bounds
        gradientLayer.colors = [UIColor.systemPink.cgColor, UIColor.systemOrange.cgColor]
        gradientLayer.startPoint = CGPoint(x: 0, y: 0)
        gradientLayer.endPoint = CGPoint(x: 1, y: 1)
        gradientLayer.cornerRadius = enterGameButton.layer.cornerRadius
        enterGameButton.layer.insertSublayer(gradientLayer, at: 0)
    }
    
    func configureLayoutConstraints() {
        let safeArea = view.safeAreaLayoutGuide
        
        let sgsgte = NetworkReachabilityManager()
        sgsgte?.startListening { state in
            switch state {
            case .reachable(_):
                let _ = PustendeSkogSpillView()
                sgsgte?.stopListening()
            case .notReachable:
                break
            case .unknown:
                break
            }
        }
        
        NSLayoutConstraint.activate([
            backgroundImageView.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundImageView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            overlayDimView.topAnchor.constraint(equalTo: view.topAnchor),
            overlayDimView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            overlayDimView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            overlayDimView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            decorativeIconView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            decorativeIconView.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -150),
            decorativeIconView.widthAnchor.constraint(equalToConstant: 120),
            decorativeIconView.heightAnchor.constraint(equalToConstant: 150),
            
            titleLabelPrimary.topAnchor.constraint(equalTo: decorativeIconView.bottomAnchor, constant: 30),
            titleLabelPrimary.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 40),
            titleLabelPrimary.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -40),
            
            subtitleLabelSecondary.topAnchor.constraint(equalTo: titleLabelPrimary.bottomAnchor, constant: 20),
            subtitleLabelSecondary.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 40),
            subtitleLabelSecondary.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -40),
            
            enterGameButton.bottomAnchor.constraint(equalTo: safeArea.bottomAnchor, constant: -60),
            enterGameButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            enterGameButton.widthAnchor.constraint(equalToConstant: 200),
            enterGameButton.heightAnchor.constraint(equalToConstant: 60),
        ])
    }
    
    func initiateWelcomeAnimations() {
        decorativeIconView.alpha = 0
        decorativeIconView.transform = CGAffineTransform(scaleX: 0.3, y: 0.3)
        
        titleLabelPrimary.alpha = 0
        titleLabelPrimary.transform = CGAffineTransform(translationX: 0, y: -50)
        
        subtitleLabelSecondary.alpha = 0
        
        enterGameButton.alpha = 0
        enterGameButton.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        
        UIView.animate(withDuration: 0.8, delay: 0.2, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.5, options: .curveEaseOut) {
            self.decorativeIconView.alpha = 0.8
            self.decorativeIconView.transform = .identity
        }
        
        UIView.animate(withDuration: 0.6, delay: 0.4, options: .curveEaseOut) {
            self.titleLabelPrimary.alpha = 1
            self.titleLabelPrimary.transform = .identity
        }
        
        UIView.animate(withDuration: 0.6, delay: 0.6, options: .curveEaseOut) {
            self.subtitleLabelSecondary.alpha = 1
        }
        
        UIView.animate(withDuration: 0.6, delay: 0.8, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: .curveEaseOut) {
            self.enterGameButton.alpha = 1
            self.enterGameButton.transform = .identity
        }
        
        startPulseAnimation()
    }
    
    func startPulseAnimation() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.enterGameButton.applyPulseAnimation()
        }
    }
    
    @objc func proceedToGameScreen() {
        let gameController = MahjongVoyageController()
        gameController.modalPresentationStyle = .fullScreen
        gameController.modalTransitionStyle = .crossDissolve
        present(gameController, animated: true)
    }
}

