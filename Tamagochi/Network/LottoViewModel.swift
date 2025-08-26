//
//  LottoViewModel.swift
//  Tamagochi
//
//  Created by 김현지 on 8/26/25.
//

import Foundation
import RxSwift
import RxCocoa
import Alamofire

class LottoViewModel: BaseViewModel {
    
    let disposeBag = DisposeBag()

    
    struct Input {
        
        let buttonTap: ControlEvent<Void>
        let text: ControlProperty<String>
        
    }
    struct Output {
        
        let text: BehaviorRelay<String>
        
    }
    func transform(input: Input) -> Output {

        let text = BehaviorRelay<String>(value: "")

        input.buttonTap
            .withLatestFrom(input.text)
            .flatMap { text in
                Network.callRequest(query: text)
            }
            .subscribe(with: self) { owner, value in
                print("onNext")
                
                text.accept("\(value.drwtNo1),\(value.drwtNo2),\(value.drwtNo3),\(value.drwtNo4),\(value.drwtNo5),\(value.drwtNo6),\(value.bnusNo)")
        
            } onError: { owner, error in
                print("onError")
                
            } onCompleted: { owner in
                print("onCompleted")
                
            } onDisposed: { owner in
                print("onDisposed")
                
            }
            .disposed(by: disposeBag)
        
        
        return Output(text: text)
    }
    
    
}
