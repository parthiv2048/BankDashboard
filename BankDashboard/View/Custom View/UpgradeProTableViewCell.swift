//
//  UpgradeProTableViewCell.swift
//  BankDashboard
//
//  Created by Parthiv Ganguly on 1/30/26.
//

import UIKit

class UpgradeProTableViewCell: UITableViewCell {
    
    // MARK: Properties
    
    private var logoImageView: UIImageView?
    private var titleLabel: UILabel?
    private var descriptionLabel: UILabel?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        setUpCell()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setUpCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setUpCell() {
        contentView.backgroundColor = .white
        
        logoImageView = UIImageView()
        logoImageView?.tintColor = .white
        logoImageView?.layer.cornerRadius = 8
        logoImageView?.image = UIImage(systemName: "gift.fill")
        logoImageView?.backgroundColor = .systemOrange
        logoImageView?.translatesAutoresizingMaskIntoConstraints = false
        
        titleLabel = UILabel()
        titleLabel?.text = "Upgrade to Pro"
        titleLabel?.textColor = .black
        titleLabel?.font = UIFont.boldSystemFont(ofSize: 20)
        titleLabel?.textAlignment = .left
        titleLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        descriptionLabel = UILabel()
        descriptionLabel?.text = "Level up your banking experience with the Pro"
        descriptionLabel?.textColor = ColorConstants.subtextColor.getColor
        descriptionLabel?.font = UIFont.systemFont(ofSize: 17)
        descriptionLabel?.textAlignment = .left
        descriptionLabel?.numberOfLines = 0
        descriptionLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        if let logoImageView = logoImageView, let titleLabel = titleLabel, let descriptionLabel = descriptionLabel {
            contentView.addSubview(logoImageView)
            
            NSLayoutConstraint.activate([
                logoImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
                logoImageView.heightAnchor.constraint(equalTo: contentView.heightAnchor, multiplier: 0.7),
                logoImageView.widthAnchor.constraint(equalTo: logoImageView.heightAnchor),
                logoImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
            ])
            
            contentView.addSubview(titleLabel)
            
            NSLayoutConstraint.activate([
                titleLabel.leadingAnchor.constraint(equalTo: logoImageView.trailingAnchor, constant: 10),
                titleLabel.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 0.7),
                titleLabel.topAnchor.constraint(equalTo: logoImageView.topAnchor)
            ])
            
            contentView.addSubview(descriptionLabel)
            
            NSLayoutConstraint.activate([
                descriptionLabel.leadingAnchor.constraint(equalTo: logoImageView.trailingAnchor, constant: 10),
                descriptionLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10),
                descriptionLabel.widthAnchor.constraint(equalTo: titleLabel.widthAnchor)
            ])
        }
    }
}
