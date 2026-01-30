//
//  Constants.swift
//  BankDashboard
//
//  Created by Parthiv Ganguly on 1/30/26.
//

import UIKit

// MARK: IDs for Custom Views

enum ViewIdentifiers: String {
    case AccountsTableViewCell = "AccountsTableViewCell"
    case UpgradeProTableViewCell = "UpgradeProTableViewCell"
}

// MARK: Colors

enum ColorConstants {
    case viewBackgroundColor
    case subtextColor
    
    var getColor: UIColor {
        switch self {
        case .viewBackgroundColor:
            return UIColor(hue: 0/360.0, saturation: 1/100.0, brightness: 86/100.0, alpha: 1.0)
        case .subtextColor:
            return .darkGray
        }
    }
}
