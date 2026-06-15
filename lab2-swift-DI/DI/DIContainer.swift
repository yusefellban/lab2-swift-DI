//
//  DIContainer.swift
//  lab2-swift-DI
//
//  Created by MacBook Pro on 15/06/2026.
//

import Foundation

import UIKit
class DIContainer{
    static let shared = DIContainer()
    private init(){}
    
    private func resolveApiService() -> ApiService{
        return ApiService.shared
    }
    
    func resolveProductsRepository() -> ProductsRepository{
        return ProductsRepositoryImp(apiService: resolveApiService())
    }
    
    func resolveProductsUseCase() -> ProductsUseCase{
        return ProductsUseCaseImp(repository: resolveProductsRepository())
    }
    
    func resolveProductsViewModel() -> ProductsViewModel{
        return ProductsViewModel(productsUseCase: resolveProductsUseCase())
    }
    
    func resolveSecondViewController() -> UIViewController{
        return ViewController(viewModel: resolveProductsViewModel())
    }
}
