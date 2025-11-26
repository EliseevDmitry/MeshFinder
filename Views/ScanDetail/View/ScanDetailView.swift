//
//  DetailView.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 26.11.2025.
//

import SwiftUI

//MARK: - View

struct ScanDetailView: View {
    let deviceB: BDevices?
    let deviceL: LanDevice?
    var body: some View {
        VStack(spacing: Const.spacingV) {
            cardView
            imageDevice
            distance()
            Spacer()
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
        .padding(.horizontal, Const.paddingH)
        .padding(.top, Const.paddingT)
        .navigationTitle(
            deviceB?.name ?? deviceL?.ipAddress ?? Const.unknown
        )
    }
}

//MARK: - Constants & Private helpers

extension ScanDetailView {
    
    enum Const {
        static let unknown = "Unknown"
        static let unavailable = "Unavailable"
        
        static let distanceVeryFar = "До объекта: >10 м"
        static let distanceFar = "До объекта: ~3-10 м"
        static let distanceNear = "До объекта: ~1-3 м"
        static let distanceVeryNear = "До объекта: ~0-1 м"
        static let distanceLessThan1m = "До объекта: менее 1 м"
        
        static let iD = "id:".uppercased()
        static let rssi = "rssi:".uppercased()
        static let dBm = "dBm"
        static let stateDevice = "Статус устройства:".uppercased()
        static let mac = "mac address:".uppercased()
        static let deviceName = "device name:".uppercased()
        
        static let iconSize: CGFloat = 150
        static let spacingV: CGFloat = 10
        static let paddingH: CGFloat = 16
        static let paddingT: CGFloat = 50
    }
    
    @ViewBuilder
    private var cardView: some View {
        Group{
            if let device = deviceB {
                HStack{
                    Text(Const.iD)
                        .font(.headline.bold())
                    Text(device.uuid.uuidString)
                        .font(.caption)
                }
                HStack{
                    Text(Const.rssi)
                        .font(.headline.bold())
                    Text("\(device.rssi.description) \(Const.dBm)")
                }
                HStack{
                    Text(Const.stateDevice)
                        .font(.headline.bold())
                    Text(device.deviceState)
                }
            }
            if let device = deviceL {
                HStack{
                    Text(Const.mac)
                        .font(.callout.bold())
                    Text(device.mac ?? Const.unavailable)
                        .font(.callout)
                }
                HStack{
                    Text(Const.deviceName)
                        .font(.callout.bold())
                    Text(device.name ?? Const.unavailable)
                        .font(.callout)
                }
            }
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
        EmptyView()
    }
    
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
            .frame(
                width: Const.iconSize,
                height: Const.iconSize
            )
            .foregroundStyle(color)
    }
    
    @ViewBuilder
    private func distance() -> some View {
        if let device = deviceB {
            Group{
                switch device.rssi {
                case Int.min ..< -70:
                    Text(Const.distanceVeryFar)
                case -70 ..< -50:
                    Text(Const.distanceFar)
                case -50 ..< -30:
                    Text(Const.distanceNear)
                case -30 ..< -10:
                    Text(Const.distanceVeryNear)
                default:
                    Text(Const.distanceLessThan1m)
                }
            }
            .font(.callout.bold())
        } else {
            EmptyView()
        }
    }
}

//MARK: - Preview

#Preview {
    NavigationView {
        ScanDetailView(
            deviceB: nil,
            deviceL: LanDevice(ipAddress: "192.168.1.2", mac: "02:00:00:00:00:00", name: "IPHOME")
        )
    }
}
