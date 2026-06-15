//
//  ProductsUseCase.swift
//  lab11-DI
//
//  Created by MacBook Pro on 14/06/2026.
//

import Foundation


protocol ProductsUseCase{
    func execute(completion: @escaping (Result<[Product], Error>) -> Void)
}

class ProductsUseCaseImp: ProductsUseCase{
    private let repository: ProductsRepository
    
    init(repository: ProductsRepository) {
        self.repository = repository
    }

    func execute(completion: @escaping (Result<[Product], Error>) -> Void) {
        repository.getProducts(completion: completion)
    }
}
