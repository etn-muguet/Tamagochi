//
//  UILabel.swift
//  Tamagochi
//
//  Created by 김현지 on 8/22/25.
//

import UIKit

extension UILabel {
    
    static func customLabel(title: String, textAlignment: NSTextAlignment, size: CGFloat) -> UILabel {
        
        let customLabel = UILabel()
        
        customLabel.text = title
        customLabel.textColor = .systemGray
        customLabel.textAlignment = textAlignment
        customLabel.font = .systemFont(ofSize: size, weight: .medium)
        customLabel.numberOfLines = 0
        
        customLabel.backgroundColor = .systemGreen //삭제
        
        return customLabel
    }
}
