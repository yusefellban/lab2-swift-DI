//
//  Product.swift
//  lab11-DI
//
//  Created by MacBook Pro on 14/06/2026.
//

import Foundation

struct Product : Codable{
    let id : Int
    let title : String
    let description : String
    let category : String
    let price : Double
    let rating : Double
    let thumbnail : String
}

struct ProductResponse: Codable {
    let products: [Product]
}
