//
//  NicknameSettingViewController.swift
//  Tamagochi
//
//  Created by 김현지 on 8/24/25.
//

import UIKit
import SnapKit
import RxSwift
import RxCocoa

class NicknameSettingViewController: UIViewController {
    
    private let disposeBag = DisposeBag()

    
    let nicknameTextField: UITextField = {
        let nicknameTextField = UITextField()
        nicknameTextField.placeholder = "닉네임입력"
        
        return nicknameTextField
    }()
    
    let naviButton = UIBarButtonItem(title: "저장", style: .plain, target: nil, action: nil)
    

    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationItem.title = "대장님 이름 정하기"

        navigationItem.rightBarButtonItem = naviButton


        view.addSubview(nicknameTextField)
        
        nicknameTextField.snp.makeConstraints { make in
            make.top.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(20)
        }
        
        bind()
        
       
        
        
    }
    
    func bind() {
        
        nicknameTextField.rx.text.orEmpty
            .bind(with: self) { owner, value in
                print(value)
                
                if value.count >= 2 && value.count <= 6 {
                                        
                    owner.naviButton.isEnabled = true
                    
                    UserDefaults.standard.set(value , forKey: "nickname")
   
                } else {
                    owner.naviButton.isEnabled = false

                }
                
            }
            .disposed(by: disposeBag)
        
        naviButton.rx.tap
            .bind(with: self) { owner, _ in
                print("저장 클릭")
//                UserDefaults.standard.set(owner.nicknameTextField.rx.text.orEmpty, forKey: "nickname")
                
                print(UserDefaults.standard.string(forKey: "nickname") ?? "")


            }
            .disposed(by: disposeBag)
        
    }
 


}
