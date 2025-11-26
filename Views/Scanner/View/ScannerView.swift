//
//  Scanner.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import SwiftUI

//MARK: - View

struct ScannerView: View {
    @StateObject private var viewModel = ScannerViewModel()
    var body: some View {
        List {
            wifiSection
            bluetoothSection
        }
        .overlay(content: {
            if viewModel.isScanning {
                LoadingAnimationView()
                    .ignoresSafeArea()
            }
            
        })
        .listStyle(.grouped)
        .navigationTitle("Scaner:")
        .toolbar {
            toolBarButtons
        }
        .showCustomAlert(alert: Binding(projectedValue: $viewModel.alertMessage))
        .dynamicTypeSize(.xSmall ... .xLarge)
    }
}

//MARK: - Constants & Private helpers

extension ScannerView {
    
    private var toolBarButtons: some ToolbarContent {
        ToolbarItemGroup(placement: .navigationBarTrailing) {
            Group{
                Button {
                    viewModel.getBDevices()
                } label: {
                    Image(systemName: Constants.bluetoothImage)
                }
                
                Button {
                    viewModel.getWDevices()
                } label: {
                    Image(systemName: Constants.wifiImage)
                }
            }
            .tint(.blue)
        }
    }
    
    private var wifiSection: some View {
        Section("Wi-fi devices:".uppercased()) {
            if viewModel.showDevices {
                ForEach(viewModel.wDevices) {device in
                    NavigationLink {
                        ScanDetailView(deviceB: nil, deviceL: device)
                    } label: {
                        WirelessDevice(deviceB: nil, deviceL: device)
                    }
                }
            } else {
                EmptyView()
            }
        }
    }
    
    private var bluetoothSection: some View {
        Section("Bluetooth devices:".uppercased()) {
            if viewModel.showDevices {
                ForEach(viewModel.bDevices) {device in
                    NavigationLink {
                        ScanDetailView(deviceB: device, deviceL: nil)
                    } label: {
                        WirelessDevice(deviceB: device, deviceL: nil)
                    }
                }
            } else {
                EmptyView()
            }
        }
    }
}

//MARK: - Preview

#Preview {
    NavigationView {
        ScannerView()
    }
}
