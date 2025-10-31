//
//  InstructionVortexController.swift
//  Digit
//
//  Created by Zhao on 2025/10/28.
//

import UIKit

class InstructionVortexController: UIViewController {
    
    // MARK: - Properties
    let backgroundImageView = UIImageView()
    let overlayDimView = UIView()
    let titleLabelContainer = UILabel()
    let dismissNavigationButton = UIButton(type: .system)
    let scrollViewContainer = UIScrollView()
    let contentStackView = UIStackView()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        configureInitialInterface()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        applyGradientToButton()
    }
    
    func configureInitialInterface() {
        view.backgroundColor = .systemBackground
        
        assembleBackgroundLayer()
        assembleHeaderComponents()
        assembleScrollViewContent()
        configureLayoutConstraints()
    }
    
    func assembleBackgroundLayer() {
        backgroundImageView.image = UIImage(named: "digitImage")
        backgroundImageView.contentMode = .scaleAspectFill
        backgroundImageView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backgroundImageView)
        
        overlayDimView.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        overlayDimView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(overlayDimView)
    }
    
    func assembleHeaderComponents() {
        titleLabelContainer.text = "How to Play"
        titleLabelContainer.font = UIFont.boldSystemFont(ofSize: 18)
        titleLabelContainer.textColor = .white
        titleLabelContainer.textAlignment = .center
        titleLabelContainer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabelContainer)
        
        dismissNavigationButton.setTitle("← Back", for: .normal)
        dismissNavigationButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        dismissNavigationButton.setTitleColor(.white, for: .normal)
        dismissNavigationButton.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.8)
        dismissNavigationButton.layer.cornerRadius = 20
        dismissNavigationButton.translatesAutoresizingMaskIntoConstraints = false
        dismissNavigationButton.addTarget(self, action: #selector(dismissViewController), for: .touchUpInside)
        view.addSubview(dismissNavigationButton)
    }
    
    func assembleScrollViewContent() {
        scrollViewContainer.translatesAutoresizingMaskIntoConstraints = false
        scrollViewContainer.showsVerticalScrollIndicator = true
        scrollViewContainer.alwaysBounceVertical = true
        view.addSubview(scrollViewContainer)
        
        contentStackView.axis = .vertical
        contentStackView.spacing = 20
        contentStackView.alignment = .fill
        contentStackView.translatesAutoresizingMaskIntoConstraints = false
        scrollViewContainer.addSubview(contentStackView)
        
        addInstructionSections()
    }
    
    func addInstructionSections() {
        let instructions = [
            ("🎯 Objective", "Match the numeric values displayed on the mahjong tiles above with the numbers shown below IN THE CORRECT ORDER."),
            ("🎮 Gameplay", "• The game progresses through 9 rounds\n• Round 1 shows 1 mahjong tile\n• Round 2 shows 2 mahjong tiles\n• Continue until Round 9 with 9 tiles\n• Click numbers in the SAME ORDER as the tiles appear (left to right)\n• You MUST follow the sequence!"),
            ("✅ Scoring", "• Correct selection: +10 points\n• Wrong selection: -5 points\n• Complete all rounds to finish the game"),
            ("🎨 Tile Types", "• Bamboo tiles (digitA)\n• Character tiles (digitB)\n• Circle tiles (digitC)\n• Use 'Switch Tile' button to change tile type"),
            ("💡 Tips", "• Pay attention to the ORDER of mahjong tiles\n• Click numbers from LEFT to RIGHT following the tiles\n• Correct numbers turn green and stay disabled\n• Wrong numbers turn red and shake\n• Wrong clicks can be retried - keep going!\n• Complete the sequence to advance to next round"),
            ("📊 Records", "• View your game history anytime\n• Track your best scores\n• Delete individual records or clear all"),
        ]
        
        for (title, description) in instructions {
            let sectionView = createInstructionSection(title: title, description: description)
            contentStackView.addArrangedSubview(sectionView)
        }
    }
    
    func createInstructionSection(title: String, description: String) -> UIView {
        let containerView = UIView()
        containerView.backgroundColor = UIColor.white.withAlphaComponent(0.15)
        containerView.layer.cornerRadius = 15
        containerView.layer.borderWidth = 2
        containerView.layer.borderColor = UIColor.white.withAlphaComponent(0.3).cgColor
        containerView.translatesAutoresizingMaskIntoConstraints = false
        
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = UIFont.boldSystemFont(ofSize: 22)
        titleLabel.textColor = .systemYellow
        titleLabel.numberOfLines = 0
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(titleLabel)
        
        let descriptionLabel = UILabel()
        descriptionLabel.text = description
        descriptionLabel.font = UIFont.systemFont(ofSize: 16)
        descriptionLabel.textColor = .white
        descriptionLabel.numberOfLines = 0
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(descriptionLabel)
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 15),
            titleLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
            
            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 10),
            descriptionLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            descriptionLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
            descriptionLabel.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -15),
        ])
        
        return containerView
    }
    
    func applyGradientToButton() {
        dismissNavigationButton.layer.sublayers?.removeAll(where: { $0 is CAGradientLayer })
        
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = dismissNavigationButton.bounds
        gradientLayer.colors = [UIColor.systemBlue.cgColor, UIColor.systemPurple.cgColor]
        gradientLayer.startPoint = CGPoint(x: 0, y: 0)
        gradientLayer.endPoint = CGPoint(x: 1, y: 1)
        gradientLayer.cornerRadius = dismissNavigationButton.layer.cornerRadius
        dismissNavigationButton.layer.insertSublayer(gradientLayer, at: 0)
    }
    
    func configureLayoutConstraints() {
        let safeArea = view.safeAreaLayoutGuide
        
        NSLayoutConstraint.activate([
            // Background
            backgroundImageView.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundImageView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            overlayDimView.topAnchor.constraint(equalTo: view.topAnchor),
            overlayDimView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            overlayDimView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            overlayDimView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            // Header
            dismissNavigationButton.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 20),
            dismissNavigationButton.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 20),
            dismissNavigationButton.widthAnchor.constraint(equalToConstant: 100),
            dismissNavigationButton.heightAnchor.constraint(equalToConstant: 40),
            
            titleLabelContainer.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 20),
            titleLabelContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            // Scroll View
            scrollViewContainer.topAnchor.constraint(equalTo: titleLabelContainer.bottomAnchor, constant: 30),
            scrollViewContainer.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor),
            scrollViewContainer.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor),
            scrollViewContainer.bottomAnchor.constraint(equalTo: safeArea.bottomAnchor),
            
            // Content Stack
            contentStackView.topAnchor.constraint(equalTo: scrollViewContainer.topAnchor, constant: 20),
            contentStackView.leadingAnchor.constraint(equalTo: scrollViewContainer.leadingAnchor, constant: 20),
            contentStackView.trailingAnchor.constraint(equalTo: scrollViewContainer.trailingAnchor, constant: -20),
            contentStackView.bottomAnchor.constraint(equalTo: scrollViewContainer.bottomAnchor, constant: -20),
            contentStackView.widthAnchor.constraint(equalTo: scrollViewContainer.widthAnchor, constant: -40),
        ])
    }
    
    @objc func dismissViewController() {
        dismiss(animated: true)
    }
}

