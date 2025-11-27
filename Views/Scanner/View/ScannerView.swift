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
        .navigationTitle(Const.title)
        .toolbar {
            toolBarButtons
        }
        .showCustomAlert(alert: Binding(projectedValue: $viewModel.alertMessage))
        .dynamicTypeSize(.xSmall ... .xLarge)
    }
}

//MARK: - Constants & Private helpers

extension ScannerView {
    enum Const {
        static let title = "Scanner:"
        static let firstSection = "Wi-fi devices:"
        static let secondSection = "Bluetooth devices:"
    }
    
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
        Section(Const.firstSection.uppercased()) {
            if viewModel.showDevices {
                getListEntitys(entity: viewModel.wDevices)
            }
        }
    }
    
    private var bluetoothSection: some View {
        Section(Const.secondSection.uppercased()) {
            if viewModel.showDevices {
                getListEntitys(entity: viewModel.bDevices)
            }
        }
    }
    
    @ViewBuilder
    func getListEntitys<T: IDeviceProtocol>(entity: [T]) -> some View {
        ForEach(entity) {device in
            NavigationLink {
                ScanDetailView(entity: device)
            } label: {
                WirelessDevice(entity: device)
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
