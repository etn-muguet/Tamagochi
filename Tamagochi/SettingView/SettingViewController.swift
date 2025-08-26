//
//  SettingViewController.swift
//  Tamagochi
//
//  Created by 김현지 on 8/22/25.
//

import UIKit
import RxSwift
import RxCocoa
import SnapKit

enum Setting: String, CaseIterable {
    case nicknameSet = "내 이름 설정하기"
    case changeTama = "다마고치 변경하기"
    case resetData = "데이터 초기화"
    

}

class SettingViewController: UIViewController {
    
    let disposeBag = DisposeBag()

    let settings = Observable.just(Setting.allCases)

    private let tableView: UITableView = {
       let tableView = UITableView()
        tableView.register(SettingTableViewCell.self, forCellReuseIdentifier: SettingTableViewCell.identifier())
        tableView.backgroundColor = .clear
        tableView.rowHeight = 70
        tableView.separatorStyle = .singleLine
       return tableView
     }()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationItem.title = "설정"
        
        configureHierarchy()
        configureLayout()
        configureView()
        
        bind()

    }
    func bind() {
        
        settings
            .bind(to: tableView.rx.items(cellIdentifier: SettingTableViewCell.identifier(), cellType: SettingTableViewCell.self)) { (row, element, cell) in
                
                cell.setLabel.text = element.rawValue
        }
        .disposed(by: disposeBag)

        
        tableView.rx.modelSelected(Setting.self)
            .bind(with: self, onNext: { owner, value in
                if value == Setting.nicknameSet {
                    print("내이름설정하기 클릭")
                    
                    let vc = NicknameSettingViewController()
                    
                    owner.navigationController?.pushViewController(vc, animated: true)
   
                } else if value == Setting.changeTama {
                    print("다마고치 변경하기 클릭")

                } else  {
                    print("데이터초기화 클릭")

                }
            })
            .disposed(by: disposeBag)

            

        
    }
    



}
extension SettingViewController: ViewDesignProtocol {
    func configureHierarchy() {
        
        view.addSubview(tableView)
    }
    
    func configureLayout() {
        
        tableView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
    }
    
    func configureView() {
   
        
    }
    
    
}
