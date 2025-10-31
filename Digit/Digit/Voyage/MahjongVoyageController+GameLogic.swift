//
//  MahjongVoyageController+GameLogic.swift
//  Digit
//
//  Created by Zhao on 2025/10/28.
//

import UIKit

extension MahjongVoyageController {
    
    func initiateNewRound() {
        // 防抖：避免在动画过程中重复进入
        // 清理上一轮的兜底任务
        pendingProceedWorkItem?.cancel()
        pendingProceedWorkItem = nil
        isRoundTransitioning = false
        currentSequenceIndex = 0
        hasUsedHintThisRound = false
        hideHintLabels()
        hintLabelCollection.removeAll()
        
        let allTiles = MahjongTileRepository.shared.fetchTileCollection(for: currentChromaType)
        // 确保取值不越界
        let safeCount = max(1, min(currentRoundIndex, 9))
        activeTileSequence = Array(allTiles.shuffled().prefix(safeCount))
        
        correctSequenceOrder = activeTileSequence.map { $0.numericValue }
        
        refreshMahjongTileDisplay()
        refreshNumericSelectionDisplay()
        updateLabelsDisplay()
        updateHintButtonState()
        
        // 确保交互可用
        // 仅数字按钮可交互
        enableNumericButtons(true)
        // 保证标签即时刷新
        DispatchQueue.main.async {
            self.updateLabelsDisplay()
            self.view.layoutIfNeeded()
        }
    }
    
    func refreshMahjongTileDisplay() {
        mahjongTileStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        for (index, tile) in activeTileSequence.enumerated() {
            let tileImageView = UIImageView(image: tile.tileImage)
            tileImageView.contentMode = .scaleAspectFit
            if useImmediateTransitionMode {
                tileImageView.alpha = 1
                tileImageView.transform = .identity
            } else {
                tileImageView.alpha = 0
                tileImageView.transform = CGAffineTransform(scaleX: 0.1, y: 0.1).rotated(by: .pi * 2)
            }
            tileImageView.applyShadowEffect()
            mahjongTileStackView.addArrangedSubview(tileImageView)
            
            if !useImmediateTransitionMode {
                UIView.animate(withDuration: 0.5, delay: Double(index) * 0.1, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.8, options: .curveEaseOut, animations: {
                    tileImageView.alpha = 1
                    tileImageView.transform = .identity
                })
            }
        }
    }
    
    func refreshNumericSelectionDisplay() {
        numericSelectionStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        numericButtonCollection.removeAll()
        
        var numericOptions = correctSequenceOrder
        // 关键修复：数字池不能超过9（因为只有1-9）
        let additionalCount = min(9, max(3, currentRoundIndex + 2))
        
        while numericOptions.count < additionalCount {
            let randomNumber = Int.random(in: 1...9)
            if !numericOptions.contains(randomNumber) {
                numericOptions.append(randomNumber)
            }
            // 防死循环：如果已经有9个数字，无法再添加
            if numericOptions.count >= 9 {
                break
            }
        }
        
        numericOptions.shuffle()
        
        let containerStackView = UIStackView()
        containerStackView.axis = .vertical
        containerStackView.distribution = .fillEqually
        containerStackView.spacing = 10
        containerStackView.translatesAutoresizingMaskIntoConstraints = false
        
        let isIPad = UIDevice.current.userInterfaceIdiom == .pad
        let itemsPerRow = isIPad ? 6 : 5
        
        var rowStackView = UIStackView()
        rowStackView.axis = .horizontal
        rowStackView.distribution = .fillEqually
        rowStackView.spacing = 10
        
        for (index, number) in numericOptions.enumerated() {
            if index % itemsPerRow == 0 {
                if index != 0 {
                    containerStackView.addArrangedSubview(rowStackView)
                }
                rowStackView = UIStackView()
                rowStackView.axis = .horizontal
                rowStackView.distribution = .fillEqually
                rowStackView.spacing = 10
            }
            
            let button = createNumericButton(withValue: number)
            rowStackView.addArrangedSubview(button)
            numericButtonCollection.append(button)
        }
        
        containerStackView.addArrangedSubview(rowStackView)
        numericSelectionStackView.addArrangedSubview(containerStackView)
    }
    
    func createNumericButton(withValue value: Int) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle("\(value)", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 28)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = UIColor.mahjongPrimaryColor
        button.layer.cornerRadius = 15
        button.layer.borderWidth = 2
        button.layer.borderColor = UIColor.white.withAlphaComponent(0.8).cgColor
        button.tag = value
        button.addTarget(self, action: #selector(handleNumericSelection(_:)), for: .touchUpInside)
        button.applyShadowEffect()
        
        return button
    }
    
    @objc func handleNumericSelection(_ sender: UIButton) {
        if isRoundTransitioning { return }
        let selectedValue = sender.tag
        
        // 检查是否已经禁用
        if !sender.isEnabled {
            return
        }
        
        // 检查是否是当前应该点击的数字
        let expectedValue = correctSequenceOrder[currentSequenceIndex]
        let isCorrect = (selectedValue == expectedValue)
        
        if isCorrect {
            // 正确选择
            animateButtonSelection(sender, isCorrect: true)
            totalScoreAccumulated += 10
            correctAnswerCount += 1
            currentSequenceIndex += 1
            
            updateLabelsDisplay()
            
            // 检查是否完成本轮
            if currentSequenceIndex >= correctSequenceOrder.count {
                // 完成一轮：仅禁用数字按钮，保持其他控件可点击
                isRoundTransitioning = true
                enableNumericButtons(false)
                displayRoundCompletionFeedback(success: true)
            }
        } else {
            // 错误选择
            animateButtonSelection(sender, isCorrect: false)
            totalScoreAccumulated = max(0, totalScoreAccumulated - 5)
            correctAnswerCount = max(0, correctAnswerCount - 1)
            
            updateLabelsDisplay()
            
            // 错误后重新启用按钮，继续游戏
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                sender.isEnabled = true
                sender.backgroundColor = UIColor.mahjongPrimaryColor
            }
        }
    }
    
    func animateButtonSelection(_ button: UIButton, isCorrect: Bool) {
        button.isEnabled = false
        
        if isCorrect {
            UIView.animate(withDuration: 0.2, animations: {
                button.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
                button.backgroundColor = UIColor.mahjongSuccessColor
            }) { _ in
                UIView.animate(withDuration: 0.2) {
                    button.transform = .identity
                }
            }
        } else {
            button.applyShakeAnimation()
            UIView.animate(withDuration: 0.3) {
                button.backgroundColor = UIColor.mahjongErrorColor
            }
        }
    }
    
    func displayRoundCompletionFeedback(success: Bool) {
        // 立即推进模式：不显示动画，直接进入下一轮
        if success && useImmediateTransitionMode {
            pendingProceedWorkItem?.cancel()
            pendingProceedWorkItem = nil
            isRoundTransitioning = true
            enableNumericButtons(false)
            DispatchQueue.main.async {
                self.proceedToNextRound()
            }
            return
        }
        let feedbackLabel = UILabel()
        feedbackLabel.text = success ? "Excellent! ✓" : "Try Again! ✗"
        feedbackLabel.font = UIFont.boldSystemFont(ofSize: 36)
        feedbackLabel.textColor = success ? .systemGreen : .systemRed
        feedbackLabel.textAlignment = .center
        feedbackLabel.alpha = 0
        feedbackLabel.isUserInteractionEnabled = false
        feedbackLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(feedbackLabel)
        
        NSLayoutConstraint.activate([
            feedbackLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            feedbackLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        
        UIView.animate(withDuration: 0.3, animations: {
            feedbackLabel.alpha = 1
            feedbackLabel.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
        }) { _ in
            UIView.animate(withDuration: 0.3, delay: 0.6, options: .curveEaseIn, animations: {
                feedbackLabel.alpha = 0
                feedbackLabel.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
            }) { _ in
                feedbackLabel.removeFromSuperview()
                self.proceedToNextRound()
            }
        }
        
        // 兜底：若动画或UI阻塞，1.2秒后强制进入下一轮
        pendingProceedWorkItem?.cancel()
        let work = DispatchWorkItem { [weak self] in
            guard let self = self, self.isRoundTransitioning else { return }
            self.proceedToNextRound()
        }
        pendingProceedWorkItem = work
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2, execute: work)
    }
    
    func proceedToNextRound() {
        // 解锁按钮
        enableNumericButtons(true)
        isRoundTransitioning = false
        hideHintLabels()
        
        if currentRoundIndex < 9 {
            currentRoundIndex += 1
            initiateNewRound()
        } else {
            concludeGameSession()
            // 完成第9轮后，切换麻将类型并重新开始
            let allTypes = TileChromaType.allCases
            if let currentIndex = allTypes.firstIndex(of: currentChromaType) {
                let nextIndex = (currentIndex + 1) % allTypes.count
                currentChromaType = allTypes[nextIndex]
            }
            currentRoundIndex = 1
            totalScoreAccumulated = 0
            correctAnswerCount = 0
            initiateNewRound()
        }
        DispatchQueue.main.async {
            self.updateLabelsDisplay()
            self.view.setNeedsLayout()
            self.view.layoutIfNeeded()
        }
    }
    
    // 仅控制数字按钮的交互，避免整页被锁死
    func enableNumericButtons(_ enabled: Bool) {
        numericButtonCollection.forEach { btn in
            btn.isEnabled = enabled
        }
    }
    
    func concludeGameSession() {
        saveGameRecordToArchive()
        
        let alertController = UIAlertController(title: "Game Completed!", message: "Final Score: \(totalScoreAccumulated)", preferredStyle: .alert)
        
        alertController.addAction(UIAlertAction(title: "Play Again", style: .default, handler: { [weak self] _ in
            self?.resetGameSession()
        }))
        
        alertController.addAction(UIAlertAction(title: "View Records", style: .default, handler: { [weak self] _ in
            self?.openHistoryArchive()
        }))
        
        // 立即模式下，为避免阻塞自动重新开局，不弹窗
        if useImmediateTransitionMode {
            return
        } else {
            present(alertController, animated: true)
        }
    }
    
    func resetGameSession() {
        currentRoundIndex = 1
        totalScoreAccumulated = 0
        correctAnswerCount = 0
        initiateNewRound()
    }
    
    func updateLabelsDisplay() {
        scoreLabelDisplay.text = "Score: \(totalScoreAccumulated)"
        roundProgressLabel.text = "Round: \(currentRoundIndex)/9"
        correctAnswerLabel.text = "Correct: \(correctAnswerCount)"
    }
    
    @objc func handleChromaSwitchAction() {
        let allTypes = TileChromaType.allCases
        if let currentIndex = allTypes.firstIndex(of: currentChromaType) {
            let nextIndex = (currentIndex + 1) % allTypes.count
            currentChromaType = allTypes[nextIndex]
        }
        
        resetGameSession()
        
        UIView.animate(withDuration: 0.3) {
            self.view.layoutIfNeeded()
        }
    }
    
    @objc func openInstructionPortal() {
        let instructionVC = InstructionVortexController()
        instructionVC.modalPresentationStyle = .fullScreen
        present(instructionVC, animated: true)
    }
    
    @objc func openHistoryArchive() {
        let historyVC = ChromaticleRecordController()
        historyVC.modalPresentationStyle = .fullScreen
        present(historyVC, animated: true)
    }
    
    func saveGameRecordToArchive() {
        let record = GameRecordEntity(scoreValue: totalScoreAccumulated, timestampDate: Date(), chromaTypeUsed: currentChromaType.rawValue)
        GameRecordArchiveManager.shared.appendRecord(record)
    }
    
    @objc func revealHintForRound() {
        if hasUsedHintThisRound {
            return
        }
        
        hasUsedHintThisRound = true
        updateHintButtonState()
        
        // 在每个麻将牌中间显示数字
        let tileViews = mahjongTileStackView.arrangedSubviews
        
        for (index, tileView) in tileViews.enumerated() {
            if index < correctSequenceOrder.count {
                let hintLabel = UILabel()
                hintLabel.text = "\(correctSequenceOrder[index])"
                hintLabel.font = UIFont.boldSystemFont(ofSize: 32)
                hintLabel.textColor = .systemYellow
                hintLabel.textAlignment = .center
                hintLabel.backgroundColor = UIColor.black.withAlphaComponent(0.7)
                hintLabel.layer.cornerRadius = 25
                hintLabel.layer.masksToBounds = true
                hintLabel.alpha = 0
                hintLabel.transform = CGAffineTransform(scaleX: 0.1, y: 0.1)
                hintLabel.translatesAutoresizingMaskIntoConstraints = false
                tileView.addSubview(hintLabel)
                
                NSLayoutConstraint.activate([
                    hintLabel.centerXAnchor.constraint(equalTo: tileView.centerXAnchor),
                    hintLabel.centerYAnchor.constraint(equalTo: tileView.centerYAnchor),
                    hintLabel.widthAnchor.constraint(equalToConstant: 50),
                    hintLabel.heightAnchor.constraint(equalToConstant: 50)
                ])
                
                hintLabelCollection.append(hintLabel)
                
                UIView.animate(withDuration: 0.4, delay: Double(index) * 0.1, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.8, options: .curveEaseOut, animations: {
                    hintLabel.alpha = 1
                    hintLabel.transform = .identity
                })
            }
        }
        
        // 3秒后隐藏提示
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            self.hideHintLabels()
        }
    }
    
    func hideHintLabels() {
        for hintLabel in hintLabelCollection {
            UIView.animate(withDuration: 0.3, animations: {
                hintLabel.alpha = 0
                hintLabel.transform = CGAffineTransform(scaleX: 0.1, y: 0.1)
            }) { _ in
                hintLabel.removeFromSuperview()
            }
        }
        hintLabelCollection.removeAll()
    }
    
    func updateHintButtonState() {
        hintRevealButton.isEnabled = !hasUsedHintThisRound
        hintRevealButton.alpha = hasUsedHintThisRound ? 0.5 : 1.0
    }
}

