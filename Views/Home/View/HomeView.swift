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
        .navigationBarTitleDisplayMode(.large)
    }
}

//MARK: - Constants

extension HomeView {
    enum Const {
        static let scanner = (label: "scaner", image: "scope")
        static let history = (label: "history", image: "list.bullet.rectangle")
    }
}

//MARK: - Preview

#Preview {
    HomeView()
}
