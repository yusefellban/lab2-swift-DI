//
//  ApiService.swift
//  lab11-DI
//
//  Created by MacBook Pro on 14/06/2026.
//

import Foundation
    
class ApiService{
    static let shared = ApiService()//singelton
    init() {}
    func fetchProducts(completion: @escaping (Result<[Product], Error>) -> Void) {
        guard let url = URL(string: "https://dummyjson.com/products") else { return }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else { return }
            
            do {
                let response = try JSONDecoder().decode(ProductResponse.self, from: data)
                completion(.success(response.products))
            } catch {
                completion(.failure(error))
            }
        }
        task.resume()
    }
}
