//
//  ProductsViewModel.swift
//  lab11-DI
//
//  Created by MacBook Pro on 14/06/2026.
//

import Foundation
class ProductsViewModel{
    private let productsUseCase: ProductsUseCase
    
    var products : [Product] = []
    var didUpdateProducts: (() -> Void)?
    
    init(productsUseCase: ProductsUseCase) {
        self.productsUseCase = productsUseCase
    }
    
    func loadProducts() {
        productsUseCase.execute { [weak self] result in
            DispatchQueue.main.async {
                guard let self = self else { return }
                
                switch result {
                case .success(let fetchedProducts):
                    self.products = fetchedProducts
                    self.didUpdateProducts!()
                case .failure(let error):
                    print("error \(error)")
                }
            }
        }
    }
    
}
