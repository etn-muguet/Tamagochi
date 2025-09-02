//
//  UIButton.swift
//  Tamagochi
//
//  Created by 김현지 on 8/28/25.
//

import UIKit

extension UIButton.Configuration {
    
    static func customButton(image: String, title: String) -> UIButton.Configuration {
        var custom = UIButton.Configuration.plain()
//        custom.image = UIImage(systemName: image)
//        custom.title = title
        custom.baseBackgroundColor = .clear
        custom.baseForegroundColor = .systemIndigo
        
        let font = UIFont.systemFont(ofSize: 14, weight: .medium)
        var container = AttributeContainer()
        container.font = font
        custom.attributedTitle = AttributedString(title, attributes: container)
        
        custom.image = UIImage(systemName: image)?.withTintColor(.systemIndigo, renderingMode: .alwaysOriginal)
        
        custom.imagePadding = 5

        
        return custom
        
        
    }
}
