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
import Toast


class LottoViewController: UIViewController {
    
    let toast: ToastStyle = {
        var toast = ToastStyle()
        toast.backgroundColor = .black.withAlphaComponent(0.5)
        toast.messageColor = .white
        toast.cornerRadius = 10
        
        return toast
    }()
    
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
        
        
        
    
        let input = LottoViewModel.Input(buttonTap: button.rx.tap, text: textField.rx.text.orEmpty, toast: toastAction, alert: showAlert)
        let output = viewModel.transform(input: input)
        
        output.text
            .bind(to: label.rx.text)
            .disposed(by: disposeBag)
  
    }
    func toastAction(message: String) {
        
        view.makeToast(message , position: .center, title: "네트워크 통신 에러")

    }
    func showAlert(message: String) {
        
        let alert = UIAlertController(title: "에러", message: message, preferredStyle: .alert)
                
                let ok1 = UIAlertAction(title: "OK", style: .default)
                let ok4 = UIAlertAction(title: "OK4", style: .cancel)
                
                alert.addAction(ok1)
                alert.addAction(ok4)
  
                
                //4.띄우기 presnt
                present(alert, animated: true)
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
