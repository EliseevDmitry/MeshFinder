//
//  HomeViewModel.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 26.11.2025.
//

import Foundation
import Combine

enum TabBar {
    case scanner
    case scanHistory
}

final class HomeViewModel: ObservableObject {
    @Published var selectedTab = TabBar.scanner
    
    
}
