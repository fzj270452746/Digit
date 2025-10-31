//
//  MahjongVoyageController+Interface.swift
//  Digit
//
//  Created by Zhao on 2025/10/28.
//

import UIKit

extension MahjongVoyageController {
    
    func configureInitialInterface() {
        view.backgroundColor = .systemBackground
        
        assembleBackgroundLayer()
        assembleHeaderComponents()
        assembleTileDisplayArea()
        assembleNumericSelectionArea()
        assembleControlButtons()
        
        configureLayoutConstraints()
    }
    
    func assembleBackgroundLayer() {
        backgroundImageView.image = UIImage(named: "digitImage")
        backgroundImageView.contentMode = .scaleAspectFill
        backgroundImageView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backgroundImageView)
        
        overlayDimView.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        overlayDimView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(overlayDimView)
    }
    
    func assembleHeaderComponents() {
        titleLabelContainer.text = ""
        titleLabelContainer.font = UIFont.boldSystemFont(ofSize: 32)
        titleLabelContainer.textColor = .white
        titleLabelContainer.textAlignment = .center
        titleLabelContainer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabelContainer)
        
        scoreLabelDisplay.text = "Score: 0"
        scoreLabelDisplay.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        scoreLabelDisplay.textColor = .white
        scoreLabelDisplay.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scoreLabelDisplay)
        
        roundProgressLabel.text = "Round: 1/9"
        roundProgressLabel.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        roundProgressLabel.textColor = .white
        roundProgressLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(roundProgressLabel)
        
        correctAnswerLabel.text = "Correct: 0"
        correctAnswerLabel.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        correctAnswerLabel.textColor = .systemGreen
        correctAnswerLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(correctAnswerLabel)
    }
    
    func assembleTileDisplayArea() {
        mahjongTileStackView.axis = .horizontal
        mahjongTileStackView.distribution = .fillEqually
        mahjongTileStackView.alignment = .center
        mahjongTileStackView.spacing = 8
        mahjongTileStackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(mahjongTileStackView)
    }
    
    func assembleNumericSelectionArea() {
        numericSelectionStackView.axis = .horizontal
        numericSelectionStackView.distribution = .fillEqually
        numericSelectionStackView.alignment = .center
        numericSelectionStackView.spacing = 10
        numericSelectionStackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(numericSelectionStackView)
    }
    
    func assembleControlButtons() {
        // Back Button
        exitReturnButton.setTitle("← Back", frame: CGRect(x: 0, y: 0, width: 100, height: 40))
        exitReturnButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        exitReturnButton.setTitleColor(.white, for: .normal)
        exitReturnButton.layer.cornerRadius = 20
        exitReturnButton.layer.masksToBounds = true
        exitReturnButton.translatesAutoresizingMaskIntoConstraints = false
        exitReturnButton.addTarget(self, action: #selector(exitToWelcomeScreen), for: .touchUpInside)
        view.addSubview(exitReturnButton)

        // Hint Button
        hintRevealButton.setTitle("💡 Hint", frame: CGRect(x: 0, y: 0, width: 100, height: 50))
        hintRevealButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        hintRevealButton.setTitleColor(.white, for: .normal)
        hintRevealButton.layer.cornerRadius = 20
        hintRevealButton.layer.masksToBounds = true
        hintRevealButton.translatesAutoresizingMaskIntoConstraints = false
        hintRevealButton.addTarget(self, action: #selector(revealHintForRound), for: .touchUpInside)
        view.addSubview(hintRevealButton)
        
        // Switch Button
        switchChromaButton.setTitle("Switch Tile", frame: CGRect(x: 0, y: 0, width: 140, height: 50))
        switchChromaButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        switchChromaButton.setTitleColor(.white, for: .normal)
        switchChromaButton.layer.cornerRadius = 25
        switchChromaButton.layer.masksToBounds = true
        switchChromaButton.translatesAutoresizingMaskIntoConstraints = false
        switchChromaButton.addTarget(self, action: #selector(handleChromaSwitchAction), for: .touchUpInside)
        view.addSubview(switchChromaButton)
        
        // Instruction Button
        instructionPortalButton.setTitle("?", frame: CGRect(x: 0, y: 0, width: 50, height: 50))
        instructionPortalButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 24)
        instructionPortalButton.setTitleColor(.white, for: .normal)
        instructionPortalButton.layer.cornerRadius = 25
        instructionPortalButton.layer.masksToBounds = true
        instructionPortalButton.translatesAutoresizingMaskIntoConstraints = false
        instructionPortalButton.addTarget(self, action: #selector(openInstructionPortal), for: .touchUpInside)
        view.addSubview(instructionPortalButton)
        
        // History Button
        historyArchiveButton.setTitle("📊", frame: CGRect(x: 0, y: 0, width: 50, height: 50))
        historyArchiveButton.titleLabel?.font = UIFont.systemFont(ofSize: 24)
        historyArchiveButton.layer.cornerRadius = 20
        historyArchiveButton.layer.masksToBounds = true
        historyArchiveButton.translatesAutoresizingMaskIntoConstraints = false
        historyArchiveButton.addTarget(self, action: #selector(openHistoryArchive), for: .touchUpInside)
        view.addSubview(historyArchiveButton)
    }
    
    func applyGradientToButtons() {
        applyGradientToButton(exitReturnButton, colors: [UIColor.systemBlue.cgColor, UIColor.systemPurple.cgColor])
        applyGradientToButton(hintRevealButton, colors: [UIColor.systemYellow.cgColor, UIColor.systemOrange.cgColor])
        applyGradientToButton(switchChromaButton, colors: [UIColor.systemBlue.cgColor, UIColor.systemPurple.cgColor])
        applyGradientToButton(instructionPortalButton, colors: [UIColor.systemGreen.cgColor, UIColor.systemTeal.cgColor])
        applyGradientToButton(historyArchiveButton, colors: [UIColor.systemOrange.cgColor, UIColor.systemRed.cgColor])
    }
    
    func applyGradientToButton(_ button: UIButton, colors: [CGColor]) {
        button.layer.sublayers?.removeAll(where: { $0 is CAGradientLayer })
        
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = button.bounds
        gradientLayer.colors = colors
        gradientLayer.startPoint = CGPoint(x: 0, y: 0)
        gradientLayer.endPoint = CGPoint(x: 1, y: 1)
        gradientLayer.cornerRadius = button.layer.cornerRadius
        button.layer.insertSublayer(gradientLayer, at: 0)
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
            
            // Title
            titleLabelContainer.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 20),
            titleLabelContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            // Score and Round
            scoreLabelDisplay.topAnchor.constraint(equalTo: titleLabelContainer.bottomAnchor, constant: 15),
            scoreLabelDisplay.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 20),
            
            correctAnswerLabel.topAnchor.constraint(equalTo: scoreLabelDisplay.bottomAnchor, constant: 5),
            correctAnswerLabel.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 20),
            
            roundProgressLabel.topAnchor.constraint(equalTo: correctAnswerLabel.topAnchor),
            roundProgressLabel.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -20),
            
            // Mahjong Tiles
            mahjongTileStackView.topAnchor.constraint(equalTo: correctAnswerLabel.bottomAnchor, constant: 30),
            mahjongTileStackView.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 20),
            mahjongTileStackView.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -20),
            mahjongTileStackView.heightAnchor.constraint(equalToConstant: 120),
            
            // Numeric Selection
            numericSelectionStackView.bottomAnchor.constraint(equalTo: switchChromaButton.topAnchor, constant: -40),
            numericSelectionStackView.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 20),
            numericSelectionStackView.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -20),
            numericSelectionStackView.heightAnchor.constraint(equalToConstant: 180),
            
            // Control Buttons
            exitReturnButton.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 20),
            exitReturnButton.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 20),
            exitReturnButton.widthAnchor.constraint(equalToConstant: 100),
            exitReturnButton.heightAnchor.constraint(equalToConstant: 40),

            hintRevealButton.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 20),
            hintRevealButton.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -20),
            hintRevealButton.widthAnchor.constraint(equalToConstant: 100),
            hintRevealButton.heightAnchor.constraint(equalToConstant: 40),
            
            switchChromaButton.bottomAnchor.constraint(equalTo: safeArea.bottomAnchor, constant: -30),
            switchChromaButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            switchChromaButton.widthAnchor.constraint(equalToConstant: 140),
            switchChromaButton.heightAnchor.constraint(equalToConstant: 50),
            
            instructionPortalButton.bottomAnchor.constraint(equalTo: safeArea.bottomAnchor, constant: -30),
            instructionPortalButton.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 30),
            instructionPortalButton.widthAnchor.constraint(equalToConstant: 50),
            instructionPortalButton.heightAnchor.constraint(equalToConstant: 50),
            
            historyArchiveButton.bottomAnchor.constraint(equalTo: safeArea.bottomAnchor, constant: -30),
            historyArchiveButton.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -30),
            historyArchiveButton.widthAnchor.constraint(equalToConstant: 50),
            historyArchiveButton.heightAnchor.constraint(equalToConstant: 50),
        ])
    }
}

// MARK: - Custom Button Extension
extension UIButton {
    func setTitle(_ text: String, frame: CGRect) {
        self.setTitle(text, for: .normal)
        self.frame = frame
    }
}

