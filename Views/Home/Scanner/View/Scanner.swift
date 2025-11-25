//
//  Scanner.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import SwiftUI

struct Scanner: View {
    var body: some View {
        List {
            wifiSection
            bluetoothSection
        }
        .listStyle(.grouped)
        .navigationTitle("Scaner:")
        .toolbar {
            toolBarButtons
        }
        .dynamicTypeSize(.xSmall ... .xLarge)
    }
}

extension Scanner {
    
    private var toolBarButtons: some ToolbarContent {
        ToolbarItemGroup(placement: .navigationBarTrailing) {
            Group{
                Button {
                    print("Search tapped")
                } label: {
                    Image(systemName: Constants.bluetoothImage)
                }
                
                Button {
                    print("Refresh tapped")
                } label: {
                    Image(systemName: Constants.wifiImage)
                }
                
                Button {
                    print("Refresh tapped")
                } label: {
                    Image(systemName: "trash")
                }
            }
            .tint(.blue)
        }
    }
    
    private var wifiSection: some View {
        Section("Wi-fi") {
            Text("1")
            Text("2")
        }
    }
    
    private var bluetoothSection: some View {
        Section("Bluetooth") {
            Text("3")
            Text("4")
        }
    }
}

#Preview {
    NavigationView {
        Scanner()
    }
}
