//
//  BoxOfficeViewController.swift
//  Tamagochi
//
//  Created by 김현지 on 8/26/25.
//

import UIKit
import SnapKit
import RxSwift
import RxCocoa
import Alamofire

class BoxOfficeViewController: UIViewController {
    
    let disposeBag = DisposeBag()

    
    let searchBar = UISearchBar()
    
    
    private let tableView: UITableView = {
       let tableView = UITableView()
        tableView.register(BoxOfficeTableViewCell.self, forCellReuseIdentifier: BoxOfficeTableViewCell.identifier())
        tableView.backgroundColor = .clear
        tableView.rowHeight = 50
        tableView.separatorStyle = .singleLine
       return tableView
     }()
    
    let list: BehaviorSubject<[DailyBoxOffice]> = BehaviorSubject(value: [] )

    override func viewDidLoad() {
        super.viewDidLoad()
        viewDesign()
        bind()
        
 
    }
    
    func bind() {
        
        list
            .bind(to: tableView.rx.items(cellIdentifier: BoxOfficeTableViewCell.identifier(), cellType: BoxOfficeTableViewCell.self)) { row, element, cell in
                
                cell.label.text = element.movieNm
                
     
            }
            .disposed(by: disposeBag)
        

        searchBar.rx.searchButtonClicked
            .withLatestFrom(searchBar.rx.text.orEmpty)
            .flatMap { text in
                Network.boxCall(query: text)
            }
            .subscribe(with: self) { owner, value in
                print("value=박스오피스")
                
                owner.list.onNext(value.boxOfficeResult.dailyBoxOfficeList)

            } onError: { owner, error in
                print("onError")

            } onCompleted: { owner in
                print("onCompleted")

            } onDisposed: { owner in
                print("onDisposed")

            }
            .disposed(by: disposeBag)

    }
    func viewDesign() {
        view.addSubview(searchBar)
        view.addSubview(tableView)
        
        searchBar.snp.makeConstraints { make in
            make.top.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(10)
        }
        tableView.snp.makeConstraints { make in
            make.top.equalTo(searchBar.snp.bottom).offset(10)
            make.horizontalEdges.bottom.equalTo(view.safeAreaLayoutGuide)
        }
        searchBar.placeholder = "yyyyMMdd"
        
    }
    



}
