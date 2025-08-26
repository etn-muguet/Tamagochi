//
//  LottoViewController.swift
//  Tamagochi
//
//  Created by 김현지 on 8/26/25.
//

import UIKit
import RxSwift
import RxCocoa
import SnapKit
import Alamofire

class LottoViewController: UIViewController {
    
    let disposeBag = DisposeBag()
    
    let textField = UITextField()
    let button = UIButton()
    let label = UILabel()
    
    private let labelText = BehaviorSubject(value: "고래밥")

    override func viewDidLoad() {
        super.viewDidLoad()
        
        viewDesign()
        bind()
        
     
        button.rx.tap
            .withLatestFrom(textField.rx.text.orEmpty)
            .flatMap { text in
                Network.callRequest(query: text)
            }
            .subscribe(with: self) { owner, value in
                print("onNext")
                
                owner.label.text = "\(value.drwtNo1),\(value.drwtNo2),\(value.drwtNo3),\(value.drwtNo4),\(value.drwtNo5),\(value.drwtNo6),\(value.bnusNo)"
                
            } onError: { owner, error in
                print("onError")

            } onCompleted: { owner in
                print("onCompleted")

            } onDisposed: { owner in
                print("onDisposed")

            }
            .disposed(by: disposeBag)

        
        


    }
    
    func bind() {
        
    }
    func viewDesign() {
        
        view.addSubview(button)
        view.addSubview(textField)
        view.addSubview(label)
        
        button.snp.makeConstraints { make in
            make.trailing.top.equalTo(view.safeAreaLayoutGuide).inset(20)
            make.height.equalTo(30)
            make.width.equalTo(40)
        }
        
        textField.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).inset(20)
            make.trailing.equalTo(button.snp.leading).offset(-10)
            make.leading.equalTo(view.safeAreaLayoutGuide).offset(20)
        }
     
        label.snp.makeConstraints { make in
            make.top.equalTo(textField.snp.bottom).offset(30)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(20)
        }
        
        view.backgroundColor = .background
        textField.placeholder = "회차 입력"
        button.setTitle("버튼", for: .normal)
        button.backgroundColor = .systemBlue
        label.text = "라벨"
        
    }

 

}
