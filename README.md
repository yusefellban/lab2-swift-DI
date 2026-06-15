# Lab 2: Swift Dependency Injection (MVVM + Clean Architecture)

This repository contains the solution for Lab 2, focusing on implementing Dependency Injection in Swift without relying on third-party frameworks. The project is structured using Clean Architecture and MVVM (Model-View-ViewModel) design patterns.

## Architecture & Structure

The codebase is organized into logical packages to separate concerns and improve maintainability:

- **Domain**: Contains the core business logic and data models (`Product.swift`, `ProductsUseCase.swift`).
- **Data**: Manages data retrieval and API communication (`ApiService.swift`, `ProductsRepository.swift`).
- **Presentation**: Handles the UI and Presentation logic using MVVM (`ViewController.swift`, `ProductsViewModel.swift`).
- **DI (Dependency Injection)**: Contains the dependency injection container and factory patterns responsible for resolving and injecting dependencies (`DIContainer.swift`, `VCFactory.swift`, `ViewControllerFactory.swift`).

## Key Concepts Demonstrated

- **Custom Dependency Injection Container**: A centralized `DIContainer` is used to register and resolve all dependencies (Services, Repositories, Use Cases, ViewModels) ensuring loose coupling.
- **Programmatic UI Initialization**: The project bypasses default Storyboard instantiation to allow injecting dependencies directly via the `ViewController`'s custom initializer (`init(viewModel:)`).
- **Factory Pattern**: Utilizes factories (`ViewControllerFactory`) to safely construct ViewControllers with their fully resolved dependency graphs.

## Setup & Running

1. Open `lab2-swift-DI.xcodeproj` in Xcode 16 or later.
2. Select an iOS Simulator.
3. Build and Run (Cmd + R).

The app starts programmatically via `SceneDelegate.swift`, which interacts with the `DIContainer` and `ViewControllerFactory` to construct and display the initial view controller.
