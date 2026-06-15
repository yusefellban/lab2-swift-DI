//
//  ViewController.swift
//  lab2-swift-DI
//
//  Created by MacBook Pro on 15/06/2026.
//

import UIKit

class ViewController: UIViewController {

    var viewModel : ProductsViewModel
    init(viewModel : ProductsViewModel){
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        viewModel.didUpdateProducts = { [weak self] in
            guard let self = self else { return }
            print(self.viewModel.products)
  
        }
        viewModel.loadProducts()
        // Do any additional setup after loading the view.
    }
    

}

