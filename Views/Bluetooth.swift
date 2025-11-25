//
//  ContentView.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import SwiftUI
import Combine

final class BluetoothViewModel: ObservableObject, IBluetoothSearcher {
    
    func bluetoothDevicesUpdated(_ devices: [BDevices]) {
        self.devices = devices
    }
    
    @Published var devices: [BDevices] = []
    
    private let service = BluetoothSearcher()
    
    init() {
        service.delegate = self
    }
    
    func start() {
        service.startBluetoothScan()
    }
    
    func stop() {
        service.stopBluetoothScan()
    }
}

final class WLANViewModel: ObservableObject, WLANSearcherDelegate {
    @Published var devices: [LanDevice] = []
    
    private let service = WLANSearcher()
    
    init() {
        service.delegate = self
    }
    
    func start() {
        service.startScan()
    }
    
    func stop() {
        service.stopScan()
    }
    
    func didUpdateDevices(_ devices: [LanDevice]) {
        DispatchQueue.main.async {
            self.devices = devices
        }
    }
}



struct BluetoothView: View {
    //@StateObject private var viewModel = BluetoothViewModel()
    @StateObject private var viewModel = WLANViewModel()
    var body: some View {
        List {
            ForEach(viewModel.devices) {device in
                BWItem(deviceB: nil, deviceL: device)
            }
        }
        .onAppear {
            viewModel.start()
        }
        .onDisappear {
            viewModel.stop()
        }
    }
}



#Preview {
    BluetoothView()
}
