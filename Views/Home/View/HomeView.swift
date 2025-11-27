//
//  HomeView.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 26.11.2025.
//

import SwiftUI

//MARK: - View

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    var body: some View {
        TabView(selection: $viewModel.selectedTab) {
            scannerTab
            historyTab
        }
        .navigationBarTitleDisplayMode(.large)
        .dynamicTypeSize(.xSmall ... .xLarge)
    }
}

//MARK: - Constants & Private helpers

extension HomeView {
    enum Const {
        static let scanner = (label: "scaner", image: "scope")
        static let history = (label: "history", image: "list.bullet.rectangle")
    }
    
    private var scannerTab: some View {
        NavigationView {
            ScannerView()
        }
        .tabItem {
            Label(
                Const.scanner.image,
                systemImage: Const.scanner.image
            )
        }
        .tag(TabBar.scanner)
    }
    
    private var historyTab: some View {
        NavigationView {
            ScanHistoryView()
        }
        .tabItem {
            Label(
                Const.history.label,
                systemImage: Const.history.image
            )
        }
        .tag(TabBar.scanHistory)
    }
}

//MARK: - Preview

#Preview {
    HomeView()
}
