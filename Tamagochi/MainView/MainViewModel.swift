//
//  MainViewModel.swift
//  Tamagochi
//
//  Created by 김현지 on 8/22/25.
//

import Foundation
import RxSwift
import RxCocoa

struct Message {
    let messege: String
 
}

final class MainViewModel: BaseViewModel {

    private let disposeBag = DisposeBag()
    
    struct Input {
        let riceButton: ControlEvent<Void>
        let waterButton: ControlEvent<Void>
        let riceText: ControlProperty<String>
        let waterText: ControlProperty<String>

        
    }
    struct Output {
        let riceCount: BehaviorRelay<String>
        let waterCount: BehaviorRelay<String>
        let levelCount: BehaviorRelay<String>
        
        let messegeText: BehaviorRelay<String>

    }
    
    func transform(input: Input) -> Output {
        
        var riceSum = 0
        var waterSum = 0
        
        let nickname = UserDefaults.standard.string(forKey: "nickname") ?? ""

        let riceNum = BehaviorRelay(value: 0)
        let waterNum = BehaviorRelay(value: 0)

        let riceCount = BehaviorRelay<String>(value: "밥알 0개")
        let waterCount = BehaviorRelay<String>(value: "물방울 0개")
        let levelCount = BehaviorRelay<String>(value: "레벨 1")
        
        lazy var messegeText = BehaviorRelay<String>(value: "\(nickname)님 안녕하세요")

        lazy var messegeList: BehaviorRelay<[Message]> = BehaviorRelay(value: [Message(messege: "\(nickname)님 으아아아아아ㄱ"),Message(messege: "\(nickname)님 좋은하루되세요"),Message(messege: "\(nickname)님 배고파요")])
        
//        let messegeText = BehaviorRelay<String>(value: <#T##String#>)


        input.riceButton
            .withLatestFrom(input.riceText)
            .map { text in
         
                if text == "" {
                    riceSum = riceSum + 1
                } else if (Int(text) ?? 0) <= 99  {
                    riceSum = riceSum + (Int(text) ?? 0)
                }
                return riceSum
            }
            .bind(with: self) { owner, num in
                
                riceNum.accept(num)

                riceCount.accept("밥알 \(num)개")
                
                let random = Int.random(in: 0...2)
                
                messegeText.accept(messegeList.value[random].messege)
        
            }
            .disposed(by: disposeBag)
        
        
        input.waterButton
            .withLatestFrom(input.waterText)
            .map { text in
                
                if text == "" {
                    waterSum = waterSum + 1
                } else if (Int(text) ?? 0) <= 49  {
                    waterSum = waterSum + (Int(text) ?? 0)
                }
                return waterSum
            }
            .bind(with: self) { owner, num in
                
                waterNum.accept(num)
                waterCount.accept("물방울 \(num)개")
            }
            .disposed(by: disposeBag)
        
        
        Observable.combineLatest(riceNum, waterNum)
            .bind(with: self) { owner, all in
                let sum = ( all.0 / 5 ) + ( all.1 / 2 )
                print(sum)
                
                let level = sum / 10
                
                if level >= 1 && level <= 10 {
                    print(level)
                    levelCount.accept("레벨 \(level)")
                }

            }
            
            .disposed(by: disposeBag)

        
            
        
        return Output(riceCount: riceCount,waterCount: waterCount,levelCount: levelCount,messegeText: messegeText)

    }

    
    
}
