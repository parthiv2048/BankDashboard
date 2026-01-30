//
//  BankDashboardTableViewCell.swift
//  BankDashboard
//
//  Created by Parthiv Ganguly on 1/30/26.
//

import UIKit

class AccountsTableViewCell: UITableViewCell {
    
    // MARK: Properties
    
    private var logoImageView: UIImageView?
    private var titleLabel: UILabel?
    private var numberLabel: UILabel?
    private var balanceLabel: UILabel?
    
    private var account: AccountCellData?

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
    
    // MARK: Set Up Account cell
    
    private func setUpCell() {
        contentView.backgroundColor = .white
        
        logoImageView = UIImageView()
        logoImageView?.tintColor = .white
        logoImageView?.layer.cornerRadius = 8
        logoImageView?.translatesAutoresizingMaskIntoConstraints = false
        
        titleLabel = UILabel()
        titleLabel?.textColor = .black
        titleLabel?.font = UIFont.boldSystemFont(ofSize: 20)
        titleLabel?.textAlignment = .left
        titleLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        numberLabel = UILabel()
        numberLabel?.textColor = ColorConstants.subtextColor.getColor
        numberLabel?.font = UIFont.systemFont(ofSize: 20)
        numberLabel?.textAlignment = .left
        numberLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        balanceLabel = UILabel()
        balanceLabel?.textColor = .black
        balanceLabel?.font = UIFont.boldSystemFont(ofSize: 20)
        balanceLabel?.textAlignment = .right
        balanceLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        if let logoImageView = logoImageView, let titleLabel = titleLabel, let numberLabel = numberLabel, let balanceLabel = balanceLabel {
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
                titleLabel.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 0.45),
                titleLabel.topAnchor.constraint(equalTo: logoImageView.topAnchor)
            ])
            
            contentView.addSubview(numberLabel)
            
            NSLayoutConstraint.activate([
                numberLabel.leadingAnchor.constraint(equalTo: logoImageView.trailingAnchor, constant: 10),
                numberLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -15),
                numberLabel.widthAnchor.constraint(equalTo: titleLabel.widthAnchor)
            ])
            
            contentView.addSubview(balanceLabel)
            
            NSLayoutConstraint.activate([
                balanceLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -15),
                balanceLabel.topAnchor.constraint(equalTo: titleLabel.topAnchor),
            ])
        }
    }
    
    // MARK: Add Account Details to Cell
    
    func addAccountData(currentAccount: AccountCellData) {
        account = currentAccount
        logoImageView?.image = UIImage(systemName: currentAccount.symbol ?? "indianrupeesign.bank.building.fill")
        logoImageView?.backgroundColor = currentAccount.symbolColor ?? .darkGray
        titleLabel?.text = currentAccount.type
        numberLabel?.text = currentAccount.number
        balanceLabel?.text = currentAccount.balance
    }

}
