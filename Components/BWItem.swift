//
//  BWItem.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import SwiftUI
import CoreBluetooth

struct BWItem: View {
    let deviceB: BDevices?
    let deviceL: LanDevice?
    
    var body: some View {
        HStack(spacing: 16){
            imageDevice
            deviceView
        }
    }
}

extension BWItem {
    
    @ViewBuilder
    private var imageDevice: some View {
        if let _ = deviceB {
            iconImage(
                systemName: Constants.bluetoothImage,
                color: .blue
            )
        } else if let _ = deviceL {
            iconImage(
                systemName: Constants.wifiImage,
                color: .blue
            )
        } else {
            EmptyView()
        }
    }

    private func iconImage(
        systemName: String,
        color: Color
    ) -> some View {
        Image(systemName: systemName)
            .resizable()
            .scaledToFit()
            .frame(width: 50, height: 50)
            .foregroundStyle(color)
    }
    
    @ViewBuilder
    private var deviceView: some View {
        //Bluetooth
        if let device = deviceB {
            VStack (alignment: .leading){
                Text("Name: \(device.name)")
                    .font(.headline.bold())
                HStack{
                    Text("ID:")
                        .font(.headline.bold())
                    Text(device.uuid.uuidString)
                        .font(.caption)
                }
                HStack{
                    Text("RSSI:")
                        .font(.headline.bold())
                    Text(device.rssi.description)
                }
                Text("Статус -")
            }
        }
            //WLAN
            if let device = deviceL {
                VStack (alignment: .leading){
                    HStack{
                        Text("IP:")
                            .font(.headline.bold())
                        Text(device.ipAddress)
                            .font(.headline)
                    }
                    HStack{
                        Text("MAC:")
                            .font(.headline.bold())
                        Text(device.mac ?? "Unavailable")
                            .font(.caption)
                    }
                    HStack{
                        Text("NAME:")
                            .font(.headline.bold())
                        Text(device.name ?? "Unavailable")
                    }
                }
            }
            //Default
            EmptyView()
    }
    
    
    
}



#Preview {
//    BWItem(deviceB: BDevices(name: "MacBook", uuid: UUID(), rssi: -23, state: .connected), deviceL: nil)
    BWItem(deviceB: nil, deviceL: LanDevice(ipAddress: "192.168.1.2", mac: "jfvjsdfbvkjdfbv", name: "IPHOME"))
}
