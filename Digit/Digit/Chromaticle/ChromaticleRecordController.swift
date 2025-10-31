//
//  ChromaticleRecordController.swift
//  Digit
//
//  Created by Zhao on 2025/10/28.
//

import UIKit

class ChromaticleRecordController: UIViewController {
    
    // MARK: - Properties
    var gameRecordsCollection: [GameRecordEntity] = []
    
    let backgroundImageView = UIImageView()
    let overlayDimView = UIView()
    let titleLabelContainer = UILabel()
    let dismissNavigationButton = UIButton(type: .system)
    let clearAllRecordsButton = UIButton(type: .system)
    let recordsTableView = UITableView()
    let emptyStatePlaceholderLabel = UILabel()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        configureInitialInterface()
        refreshRecordsData()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        applyGradientToButtons()
    }
    
    func configureInitialInterface() {
        view.backgroundColor = .systemBackground
        
        assembleBackgroundLayer()
        assembleHeaderComponents()
        assembleTableViewComponent()
        assembleEmptyStateComponent()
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
        titleLabelContainer.text = "Records"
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
        
        clearAllRecordsButton.setTitle("Clear All", for: .normal)
        clearAllRecordsButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        clearAllRecordsButton.setTitleColor(.white, for: .normal)
        clearAllRecordsButton.backgroundColor = UIColor.systemRed.withAlphaComponent(0.8)
        clearAllRecordsButton.layer.cornerRadius = 20
        clearAllRecordsButton.translatesAutoresizingMaskIntoConstraints = false
        clearAllRecordsButton.addTarget(self, action: #selector(handleClearAllRecords), for: .touchUpInside)
        view.addSubview(clearAllRecordsButton)
    }
    
    func assembleTableViewComponent() {
        recordsTableView.delegate = self
        recordsTableView.dataSource = self
        recordsTableView.backgroundColor = .clear
        recordsTableView.separatorStyle = .none
        recordsTableView.register(RecordCellView.self, forCellReuseIdentifier: "RecordCellView")
        recordsTableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(recordsTableView)
    }
    
    func assembleEmptyStateComponent() {
        emptyStatePlaceholderLabel.text = "No game records yet.\nStart playing to create records!"
        emptyStatePlaceholderLabel.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        emptyStatePlaceholderLabel.textColor = .white
        emptyStatePlaceholderLabel.textAlignment = .center
        emptyStatePlaceholderLabel.numberOfLines = 0
        emptyStatePlaceholderLabel.translatesAutoresizingMaskIntoConstraints = false
        emptyStatePlaceholderLabel.isHidden = true
        view.addSubview(emptyStatePlaceholderLabel)
    }
    
    func applyGradientToButtons() {
        applyGradientToButton(dismissNavigationButton, colors: [UIColor.systemBlue.cgColor, UIColor.systemPurple.cgColor])
        applyGradientToButton(clearAllRecordsButton, colors: [UIColor.systemRed.cgColor, UIColor.systemOrange.cgColor])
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
            
            // Header
            dismissNavigationButton.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 20),
            dismissNavigationButton.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 20),
            dismissNavigationButton.widthAnchor.constraint(equalToConstant: 100),
            dismissNavigationButton.heightAnchor.constraint(equalToConstant: 40),
            
            titleLabelContainer.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 20),
            titleLabelContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            clearAllRecordsButton.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 20),
            clearAllRecordsButton.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -20),
            clearAllRecordsButton.widthAnchor.constraint(equalToConstant: 100),
            clearAllRecordsButton.heightAnchor.constraint(equalToConstant: 40),
            
            // Table View
            recordsTableView.topAnchor.constraint(equalTo: titleLabelContainer.bottomAnchor, constant: 30),
            recordsTableView.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor),
            recordsTableView.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor),
            recordsTableView.bottomAnchor.constraint(equalTo: safeArea.bottomAnchor),
            
            // Empty State
            emptyStatePlaceholderLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStatePlaceholderLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            emptyStatePlaceholderLabel.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 40),
            emptyStatePlaceholderLabel.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -40),
        ])
    }
    
    func refreshRecordsData() {
        gameRecordsCollection = GameRecordArchiveManager.shared.fetchAllRecords()
        recordsTableView.reloadData()
        
        emptyStatePlaceholderLabel.isHidden = !gameRecordsCollection.isEmpty
        recordsTableView.isHidden = gameRecordsCollection.isEmpty
    }
    
    @objc func dismissViewController() {
        dismiss(animated: true)
    }
    
    @objc func handleClearAllRecords() {
        let alertController = UIAlertController(title: "Clear All Records", message: "Are you sure you want to delete all game records?", preferredStyle: .alert)
        
        alertController.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alertController.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: { [weak self] _ in
            GameRecordArchiveManager.shared.purgeAllRecords()
            self?.refreshRecordsData()
        }))
        
        present(alertController, animated: true)
    }
}

// MARK: - UITableView Delegate & DataSource
extension ChromaticleRecordController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return gameRecordsCollection.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "RecordCellView", for: indexPath) as! RecordCellView
        let record = gameRecordsCollection[indexPath.row]
        cell.configureCell(with: record, index: indexPath.row + 1)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            let record = gameRecordsCollection[indexPath.row]
            GameRecordArchiveManager.shared.removeRecord(withIdentifier: record.recordIdentifier)
            refreshRecordsData()
        }
    }
}

// MARK: - Custom Record Cell
class RecordCellView: UITableViewCell {
    
    let containerView = UIView()
    let rankLabel = UILabel()
    let scoreLabel = UILabel()
    let dateLabel = UILabel()
    let tileTypeLabel = UILabel()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureCell() {
        backgroundColor = .clear
        selectionStyle = .none
        
        containerView.backgroundColor = UIColor.white.withAlphaComponent(0.15)
        containerView.layer.cornerRadius = 15
        containerView.layer.borderWidth = 2
        containerView.layer.borderColor = UIColor.white.withAlphaComponent(0.3).cgColor
        containerView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(containerView)
        
        rankLabel.font = UIFont.boldSystemFont(ofSize: 24)
        rankLabel.textColor = .systemYellow
        rankLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(rankLabel)
        
        scoreLabel.font = UIFont.boldSystemFont(ofSize: 22)
        scoreLabel.textColor = .white
        scoreLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(scoreLabel)
        
        dateLabel.font = UIFont.systemFont(ofSize: 14)
        dateLabel.textColor = .lightGray
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(dateLabel)
        
        tileTypeLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        tileTypeLabel.textColor = .systemTeal
        tileTypeLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(tileTypeLabel)
        
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 5),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -5),
            
            rankLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            rankLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            
            scoreLabel.leadingAnchor.constraint(equalTo: rankLabel.trailingAnchor, constant: 20),
            scoreLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 15),
            
            dateLabel.leadingAnchor.constraint(equalTo: rankLabel.trailingAnchor, constant: 20),
            dateLabel.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -15),
            
            tileTypeLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
            tileTypeLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
        ])
    }
    
    func configureCell(with record: GameRecordEntity, index: Int) {
        rankLabel.text = "#\(index)"
        scoreLabel.text = "Score: \(record.scoreValue)"
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .medium
        dateFormatter.timeStyle = .short
        dateLabel.text = dateFormatter.string(from: record.timestampDate)
        
        tileTypeLabel.text = record.chromaTypeUsed
    }
}

