//
//  TamaPickCollectionViewCell.swift
//  Tamagochi
//
//  Created by 김현지 on 8/28/25.
//

import UIKit
import SnapKit

class TamaPickCollectionViewCell: UICollectionViewCell {
    
    let tamaImage = UIImageView()
    
    let label = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.addSubview(tamaImage)
        contentView.addSubview(label)
        
        tamaImage.snp.makeConstraints { make in
            make.size.equalTo(110)
            make.centerX.equalTo(contentView)
            make.top.equalTo(contentView.safeAreaLayoutGuide).offset(15)
        }
        
        label.snp.makeConstraints { make in
            make.top.equalTo(tamaImage.snp.bottom).offset(5)
            make.horizontalEdges.equalTo(contentView.safeAreaLayoutGuide).inset(10)
        }
        label.text = "dshfsalhaslkfhshfsa"
        
        contentView.backgroundColor = .systemMint
        
        
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
