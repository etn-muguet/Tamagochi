//
//  BoxOfficeViewModel.swift
//  Tamagochi
//
//  Created by 김현지 on 8/26/25.
//

import Foundation
import RxCocoa
import RxSwift

class BoxOfficeViewModel: BaseViewModel {
    
    let disposeBag = DisposeBag()

 
    struct Input {
        
        let searchButtonClicked: ControlEvent<Void>
        let text: ControlProperty<String>
        
    }
    struct Output {
        
        let list: BehaviorSubject<[DailyBoxOffice]>
        
        
    }
    func transform(input: Input) -> Output {
        
        let list: BehaviorSubject<[DailyBoxOffice]> = BehaviorSubject(value: [] )
        
     
        input.searchButtonClicked
            .withLatestFrom(input.text)
            .flatMap { text in
                Network.boxCall(query: text)
            }
            .subscribe(with: self) { owner, value in
                print("value=박스오피스")
                
                list.onNext(value.boxOfficeResult.dailyBoxOfficeList)

            } onError: { owner, error in
                print("onError")

            } onCompleted: { owner in
                print("onCompleted")

            } onDisposed: { owner in
                print("onDisposed")

            }
            .disposed(by: disposeBag)
        
        return Output(list: list)
    }
    
    
}
