//
//  AccountCellData.swift
//  BankDashboard
//
//  Created by Parthiv Ganguly on 1/30/26.
//

import UIKit

struct AccountCellData {
    var type: String?
    var number: String?
    var balance: String?
    var symbol: String?
    var symbolColor: UIColor?
    
    // MARK: Generate Mock Data
    
    static func generateMockData() -> [AccountCellData] {
        var accounts: [AccountCellData] = []
        
        let checkingAccount = AccountCellData(type: "Checking", number: "900-648-073", balance: "$20,891.50", symbol: "indianrupeesign.bank.building.fill", symbolColor: .systemBlue)
        let savingAccount = AccountCellData(type: "Savings", number: "547-089-001", balance: "$4,865.23", symbol: "indianrupeesign.bank.building.fill", symbolColor: .green)
        let creditAccount = AccountCellData(type: "Credit Card", number: "020-000-961", balance: "$502.77", symbol: "creditcard.fill", symbolColor: .red)
        let mortgageAccount = AccountCellData(type: "Mortgage", number: "332-001-708", balance: "$196,433.81", symbol: "house.fill", symbolColor: .darkGray)
        
        accounts.append(checkingAccount)
        accounts.append(savingAccount)
        accounts.append(creditAccount)
        accounts.append(mortgageAccount)
        
        return accounts
    }
}

