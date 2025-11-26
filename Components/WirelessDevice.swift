//
//  BWItem.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import SwiftUI
import CoreBluetooth

//MARK: - View

struct WirelessDevice: View {
    let deviceB: BDevices?
    let deviceL: LanDevice?
    
    var body: some View {
        HStack(spacing: Const.spacing){
            imageDevice
            deviceView
        }
    }
}

//MARK: - Constants & Private helpers

extension WirelessDevice {
    enum Const {
        static let iD = "id:".uppercased()
        static let rssi = "rssi:".uppercased()
        static let name = "Name:"
        static let unavailable = "Unavailable"
        static let mac = "mac:"
        static let ip = "ip:"
        static let imageWH: CGFloat = 50
        static let imageColor: Color = .blue
        static let spacing: CGFloat = 16
    }
    
    @ViewBuilder
    private var imageDevice: some View {
        if let _ = deviceB {
            iconImage(
                systemName: Constants.bluetoothImage,
                color: Const.imageColor
            )
        } else if let _ = deviceL {
            iconImage(
                systemName: Constants.wifiImage,
                color: Const.imageColor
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
            .frame(
                width: Const.imageWH,
                height: Const.imageWH
            )
            .foregroundStyle(color)
    }
    
    @ViewBuilder
    private var deviceView: some View {
        //Bluetooth
        if let device = deviceB {
            VStack (alignment: .leading){
                Text("\(Const.name) \(device.name)")
                    .font(.headline.bold())
                HStack{
                    Text(Const.iD)
                        .font(.headline.bold())
                    Text(device.uuid.uuidString)
                        .font(.caption)
                }
                HStack{
                    Text(Const.rssi)
                        .font(.headline.bold())
                    Text(device.rssi.description)
                }
            }
        }
        //WLAN
        if let device = deviceL {
            VStack (alignment: .leading){
                HStack{
                    Text(Const.ip.uppercased())
                        .font(.headline.bold())
                    Text(device.ipAddress)
                        .font(.headline)
                }
                HStack{
                    Text(Const.mac.uppercased())
                        .font(.headline.bold())
                    Text(device.mac ?? Const.unavailable)
                        .font(.caption)
                }
                HStack{
                    Text(Const.name.uppercased())
                        .font(.headline.bold())
                    Text(device.name ?? Const.unavailable)
                }
            }
        }
        //Default
        EmptyView()
    }  
}

//MARK: - Preview

#Preview {
    WirelessDevice(
        deviceB: BDevices(
            name: "MacBook",
            uuid: UUID(),
            rssi: -23,
            state: .connected
        ),
        deviceL: nil
    )
    
    WirelessDevice(
        deviceB: nil,
        deviceL: LanDevice(
            ipAddress: "192.168.1.2",
            mac: "02:00:00:00:00:00",
            name: "IPHOME"
        )
    )
}
