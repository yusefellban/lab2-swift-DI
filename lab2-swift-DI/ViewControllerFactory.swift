//
//  SecondViewControllerFactory.swift
//  lab2-swift-DI
//
//  Created by MacBook Pro on 15/06/2026.
//

import Foundation
//

import UIKit
class ViewControllerFactory : VCFactory{
    private let container : DIContainer
    
    init(container : DIContainer){
        self.container = container
    }
    
    func makeVC() -> UIViewController {
        let vc = container.resolveSecondViewController()
        vc.modalTransitionStyle = .flipHorizontal
        vc.modalPresentationStyle = .fullScreen
        return vc
    }
}
