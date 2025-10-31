//
//  MahjongVoyageController.swift
//  Digit
//
//  Created by Zhao on 2025/10/28.
//

import UIKit

class MahjongVoyageController: UIViewController {
    
    // MARK: - Properties
    var currentChromaType: TileChromaType = .bamboo
    var currentRoundIndex: Int = 1
    var totalScoreAccumulated: Int = 0
    var correctAnswerCount: Int = 0
    var activeTileSequence: [MahjongTileEntity] = []
    var correctSequenceOrder: [Int] = []
    var currentSequenceIndex: Int = 0
    var hasUsedHintThisRound: Bool = false
    var hintLabelCollection: [UILabel] = []
    var isRoundTransitioning: Bool = false
    var pendingProceedWorkItem: DispatchWorkItem?
    var useImmediateTransitionMode: Bool = true
    
    let backgroundImageView = UIImageView()
    let overlayDimView = UIView()
    let titleLabelContainer = UILabel()
    let scoreLabelDisplay = UILabel()
    let roundProgressLabel = UILabel()
    let correctAnswerLabel = UILabel()
    
    let mahjongTileStackView = UIStackView()
    let numericSelectionStackView = UIStackView()
    let switchChromaButton = UIButton(type: .system)
    let instructionPortalButton = UIButton(type: .system)
    let historyArchiveButton = UIButton(type: .system)
    let hintRevealButton = UIButton(type: .system)
    let exitReturnButton = UIButton(type: .system)
    
    var numericButtonCollection: [UIButton] = []
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        configureInitialInterface()
        adjustLayoutForDeviceType()
        initiateNewRound()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        applyGradientToButtons()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        addWelcomeAnimation()
    }
    
    func addWelcomeAnimation() {
        titleLabelContainer.applyBounceAnimation()
    }
    
    @objc func exitToWelcomeScreen() {
        dismiss(animated: true)
    }
}

