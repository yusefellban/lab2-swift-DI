//
//  ProductsRepository.swift
//  lab11-DI
//
//  Created by MacBook Pro on 14/06/2026.
//

import Foundation

protocol ProductsRepository{
    func getProducts(completion: @escaping (Result<[Product], Error>) -> Void)
}

class ProductsRepositoryImp: ProductsRepository{
    private let apiService: ApiService
    
    init(apiService: ApiService) {
        self.apiService = apiService
    }

    func getProducts(completion: @escaping (Result<[Product], Error>) -> Void) {
        apiService.fetchProducts(completion: completion)
    }
}
