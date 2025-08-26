//
//  SettingTableViewCell.swift
//  Tamagochi
//
//  Created by 김현지 on 8/22/25.
//

import UIKit
import SnapKit

class SettingTableViewCell: UITableViewCell {
    
//    let identifier = "SettingTableViewCell"
    
    let iconImage = UIImageView()
    let setLabel = UILabel()
    let button = UIButton()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier )
        
        contentView.addSubview(iconImage)
        contentView.addSubview(setLabel)
        contentView.addSubview(button)
        
        iconImage.snp.makeConstraints { make in
            make.size.equalTo(30)
            make.leading.equalTo(contentView.safeAreaLayoutGuide).offset(10)
            make.centerY.equalTo(contentView)
        }
        button.snp.makeConstraints { make in
            make.trailing.equalTo(contentView.safeAreaLayoutGuide).inset(10)
            make.centerY.equalTo(contentView)
        }
        
        setLabel.snp.makeConstraints { make in
            make.centerY.equalTo(contentView)
            make.leading.equalTo(iconImage.snp.trailing).offset(10)
            make.width.equalTo(150)
        
        }
        iconImage.backgroundColor = .black
        button.setTitle("닉네임 설정", for: .normal)
        
        backgroundColor = .clear
        
        
        
        
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
