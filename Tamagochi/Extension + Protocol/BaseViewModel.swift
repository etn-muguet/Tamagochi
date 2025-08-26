//
//  BaseViewModel.swift
//  Tamagochi
//
//  Created by 김현지 on 8/26/25.
//

import Foundation

protocol BaseViewModel {
    
    associatedtype Input
    associatedtype Output

    
    func transform(input: Input) -> Output
}
