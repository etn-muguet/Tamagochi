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
import Toast

class LottoViewModel: BaseViewModel {
    
    let disposeBag = DisposeBag()
    

    
    struct Input {
        
        let buttonTap: ControlEvent<Void>
        let text: ControlProperty<String>
        let toast: (String) -> Void
        let alert: (String) -> Void

        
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
                    .debug("통신 옵저버블")
                    
            }
            .retry(3)
//            .catchAndReturn(Lotto(drwNoDate: "에러발생", drwtNo1: 0, drwtNo2: 0, drwtNo3: 0, drwtNo4: 0, drwtNo5: 0, drwtNo6: 0, bnusNo: 0))
            .debug("버튼탭 옵저버블^^")
            .subscribe(with: self) { owner, value in
                print("onNext")
                
                text.accept(value.allNum)
        
            } onError: { owner, error in
                print("onError")
                
                input.toast("\(error)")

                
                if let afError = error as? AFError,
                   let urlError = afError.underlyingError as? URLError {
                    switch urlError.code {
                    case .notConnectedToInternet:
                        input.alert("인터넷 연결이 끊겼습니다.")
                        
                        
                    default: 0
                    }
                }
            } onCompleted: { owner in
                print("onCompleted")
                
            } onDisposed: { owner in
                print("onDisposed")
                
            }
            .disposed(by: disposeBag)
        
        
        return Output(text: text)
    }
    
    
}
