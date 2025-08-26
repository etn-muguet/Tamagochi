//
//  TamaPickViewController.swift
//  Tamagochi
//
//  Created by 김현지 on 8/26/25.
//

import UIKit

class TamaPickViewController: UIViewController {
    
    let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout())
    
    static func layout() -> UICollectionViewFlowLayout {
        let layout = UICollectionViewFlowLayout()
        let deviceSize = UIScreen.main.bounds.width
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        layout.itemSize = CGSize(width: deviceSize / 3, height: deviceSize / 2)
        return layout
    }

    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
}
