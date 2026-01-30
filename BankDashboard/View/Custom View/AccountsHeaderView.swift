//
//  AccountsHeaderView.swift
//  BankDashboard
//
//  Created by Parthiv Ganguly on 1/30/26.
//

import UIKit

class AccountsHeaderView: UITableViewHeaderFooterView {
    
    override init(reuseIdentifier: String?) {
        super.init(reuseIdentifier: reuseIdentifier)
        let headerLabel = UILabel()
        headerLabel.font = UIFont.boldSystemFont(ofSize: 30)
        headerLabel.text = "Accounts"
        headerLabel.textColor = .black
        headerLabel.textAlignment = .left
        headerLabel.translatesAutoresizingMaskIntoConstraints = false
        
        contentView.addSubview(headerLabel)
        
        NSLayoutConstraint.activate([
            headerLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            headerLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}
