//
//  TamaPickViewController.swift
//  Tamagochi
//
//  Created by 김현지 on 8/26/25.
//

import UIKit
import SnapKit
import RxSwift
import RxCocoa


class TamaPickViewController: UIViewController {
    
    let disposeBag = DisposeBag()
    
    let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout())
    
    static func layout() -> UICollectionViewFlowLayout {
        let layout = UICollectionViewFlowLayout()
        let deviceSize = UIScreen.main.bounds.width
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        layout.itemSize = CGSize(width: deviceSize / 3, height: deviceSize / 2.5)
        return layout
    }
    let list = Observable.just([UIImage(named: "1-9"),UIImage(named: "2-9"),UIImage(named: "3-9")],)

    override func viewDidLoad() {
        super.viewDidLoad()
        layout()
        bind()
        
        collectionView.register(TamaPickCollectionViewCell.self, forCellWithReuseIdentifier: TamaPickCollectionViewCell.identifier())
        

    }
    func bind() {
        
        list
            .bind(to: collectionView.rx.items(cellIdentifier: TamaPickCollectionViewCell.identifier(), cellType: TamaPickCollectionViewCell.self)) {(row, element, cell) in
                
                cell.tamaImage.image = element
            }
         .disposed(by: disposeBag)
        
    }
    func layout() {
        
        view.addSubview(collectionView)
        
        collectionView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
        collectionView.backgroundColor = .systemCyan

        
        
    }
    
}
