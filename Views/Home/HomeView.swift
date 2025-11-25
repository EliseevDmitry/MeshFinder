//
//  HomeView.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 26.11.2025.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    var body: some View {
        TabView(selection: $viewModel.selectedTab) {
            NavigationView {
                Scanner()
            }
            .tabItem {
                Label("scaner", systemImage: "scope")
            }
            .tag(TabBar.scanner)
            NavigationView {
                ScanHistoryView()
            }
            .tabItem {
                Label("history", systemImage: "list.bullet.rectangle")
            }
            .tag(TabBar.scanHistory)
        }
        .navigationBarTitleDisplayMode(.large)
    }
}

#Preview {
    HomeView()
}
