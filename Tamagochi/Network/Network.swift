//
//  Network.swift
//  Tamagochi
//
//  Created by 김현지 on 8/26/25.
//

import Foundation
import Alamofire
import RxSwift
import RxCocoa

struct Lotto: Decodable {
    let drwNoDate: String
    let drwtNo1: Int
    let drwtNo2: Int
    let drwtNo3: Int
    let drwtNo4: Int
    let drwtNo5: Int
    let drwtNo6: Int
    let bnusNo: Int
    
    var allNum: String  {
        return  "\(drwtNo1),\(drwtNo2),\(drwtNo3),\(drwtNo4),\(drwtNo5),\(drwtNo6),\(bnusNo)"
    }
}

struct BoxOffice: Decodable {
    let boxOfficeResult: BoxOfficeResult
}

struct BoxOfficeResult: Decodable {
    let dailyBoxOfficeList: [DailyBoxOffice]
}

struct DailyBoxOffice: Decodable {
    let movieNm: String
}


class Network {
    

    
    static func boxCall(query: String) -> Observable<BoxOffice> {
        
        return Observable.create { observer in
            
            let url = "https://www.kobis.or.kr/kobisopenapi/webservice/rest/boxoffice/searchDailyBoxOfficeList.json?key=6c028671f6d06585fbfed527b69bf254&targetDt=\(query)"
            
            AF.request(url).responseDecodable(of: BoxOffice.self) { response in
                print(response)
                
                switch response.result {
                case .success(let value):
                    print("성공")
                    
                    observer.onNext(value)
                    observer.onCompleted()
                    
                case .failure(let error):
                    print("실패")
                    
                    
                    if let afError = error as? AFError,
                       let urlError = afError.underlyingError as? URLError {
                        switch urlError.code {
                        case .notConnectedToInternet:
                            print("인터넷이 연결ㄴ.")
                            observer.onError(urlError)

                        default:
                            print("기타 오류: \(urlError)")
                        }
                        
                    } else {
                        observer.onError(error)

                    }
                    
                    
                }
            }
            
            return Disposables.create()
        }
        

    
    }
    
    static func callRequest(query: String) -> Observable<Lotto> {
        
        return Observable.create { observer in
            
            let url = "https://www.dhlottery.co.kr/common.do?method=getLottoNumber&drwNo=\(query)"
            
            AF.request(url).responseDecodable(of: Lotto.self) { response in
                print(response)
                
                switch response.result {
                case .success(let value):
                    print("성공")
                    
                    observer.onNext(value)
                    observer.onCompleted()
                    
                case .failure(let error):
                    print("실패")
                    
                    observer.onError(error)
                }
            }
            
            return Disposables.create()
        }
        

    
    }
}
