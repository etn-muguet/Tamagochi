//
//  Identifier.swift
//  Tamagochi
//
//  Created by 김현지 on 8/22/25.
//

import UIKit

extension UITableViewCell {
    
    static func identifier() -> String {
        return String(describing: self)
    }

}
extension UICollectionViewCell {
    
    static func identifier() -> String {
        return String(describing: self)
    }

}
