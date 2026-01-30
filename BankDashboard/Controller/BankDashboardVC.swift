//
//  ViewController.swift
//  BankDashboard
//
//  Created by Parthiv Ganguly on 1/30/26.
//

import UIKit

class BankDashboardVC: UIViewController {
    
    // MARK: Properties
    
    private var dashboardTableView: UITableView?
    private var accounts: [AccountCellData]?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpDashboard()
    }
    
    // MARK: Set Up Dashboard
    
    private func setUpDashboard() {
        view.backgroundColor = ColorConstants.viewBackgroundColor.getColor
        accounts = AccountCellData.generateMockData()
        
        dashboardTableView = UITableView()
        dashboardTableView?.backgroundColor = ColorConstants.viewBackgroundColor.getColor
        dashboardTableView?.dataSource = self
        dashboardTableView?.delegate = self
        dashboardTableView?.register(AccountsTableViewCell.self, forCellReuseIdentifier: ViewIdentifiers.AccountsTableViewCell.rawValue)
        dashboardTableView?.register(UpgradeProTableViewCell.self, forCellReuseIdentifier: ViewIdentifiers.UpgradeProTableViewCell.rawValue)
        dashboardTableView?.register(AccountsHeaderView.self, forHeaderFooterViewReuseIdentifier: "AccountsHeaderView")
        dashboardTableView?.translatesAutoresizingMaskIntoConstraints = false
        
        if let dashboardTableView = dashboardTableView {
            view.addSubview(dashboardTableView)
            
            NSLayoutConstraint.activate([
                dashboardTableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
                dashboardTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                dashboardTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                dashboardTableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
            ])
        }
    }
}

// MARK: Table View Data Source

extension BankDashboardVC: UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        2
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            1
        case 1:
            accounts?.count ?? 0
        default:
            0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0 {
            let upgradeProCell = dashboardTableView?.dequeueReusableCell(withIdentifier: ViewIdentifiers.UpgradeProTableViewCell.rawValue) as? UpgradeProTableViewCell
            return upgradeProCell ?? UITableViewCell()
        }
        
        let currentAccount = accounts?[indexPath.row] ?? AccountCellData()
        let accountsCell = dashboardTableView?.dequeueReusableCell(withIdentifier: ViewIdentifiers.AccountsTableViewCell.rawValue) as? AccountsTableViewCell
        accountsCell?.addAccountData(currentAccount: currentAccount)
        
        return accountsCell ?? UITableViewCell()
    }
}

// MARK: Table View Delegate

extension BankDashboardVC: UITableViewDelegate {
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        switch section {
        case 0:
            createDashboardHeader()
        case 1:
            dashboardTableView?.dequeueReusableHeaderFooterView(withIdentifier: "AccountsHeaderView") as? AccountsHeaderView ?? UIView()
        default:
            UIView()
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        90
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        60
    }
    
    // MARK: Dashboard Header
    
    func createDashboardHeader() -> UIView {
        let headerView = UIView()
        headerView.translatesAutoresizingMaskIntoConstraints = false
        let headerLabel = UILabel()
        headerLabel.font = UIFont.boldSystemFont(ofSize: 40)
        headerLabel.text = "Dashboard"
        headerLabel.textColor = .black
        headerLabel.textAlignment = .left
        headerLabel.translatesAutoresizingMaskIntoConstraints = false
        
        headerView.addSubview(headerLabel)
        
        NSLayoutConstraint.activate([
            headerLabel.topAnchor.constraint(equalTo: headerView.topAnchor),
            headerLabel.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 10)
        ])
        
        return headerView
    }
}
