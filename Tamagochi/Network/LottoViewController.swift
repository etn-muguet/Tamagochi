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
    
    let viewModel = LottoViewModel()
    
    let disposeBag = DisposeBag()
    
    let textField = UITextField()
    let button = UIButton()
    var label = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        viewDesign()
        bind()
        
        

    }
    
    func bind() {
        
        let input = LottoViewModel.Input(buttonTap: button.rx.tap, text: textField.rx.text.orEmpty)
        let output = viewModel.transform(input: input)
        
        output.text
            .bind(to: label.rx.text)
            .disposed(by: disposeBag)
  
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
