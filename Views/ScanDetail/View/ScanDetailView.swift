//
//  DetailView.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 26.11.2025.
//

import SwiftUI
import CoreBluetooth

//MARK: - View

struct ScanDetailView: View {
    let entity: any IDeviceProtocol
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
        .navigationTitle(entity.name)
        .dynamicTypeSize(.xSmall ... .xLarge)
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
        static let imageColor: Color = .blue
        
        static let iconSize: CGFloat = 150
        static let spacingV: CGFloat = 10
        static let paddingH: CGFloat = 16
        static let paddingT: CGFloat = 50
    }
    
    @ViewBuilder
    private var cardView: some View {
        Group{
            switch entity.type {
            case .bluetooth:
                if let bDevice = entity as? BDevice {
                    VStack(alignment: .leading) {
                        HStack {
                            Text(Const.iD)
                                .font(.callout.bold())
                            Text(bDevice.uuid.uuidString)
                                .font(.callout)
                        }
                        HStack {
                            Text(Const.rssi)
                                .font(.callout.bold())
                            Text("\(bDevice.rssi) \(Const.dBm)")
                                .font(.callout)
                        }
                        HStack {
                            Text(Const.stateDevice)
                                .font(.callout.bold())
                            Text(bDevice.deviceState)
                                .font(.callout)
                        }
                    }
                }
            case .wifi:
                if let lDevice = entity as? LanDevice {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text(Const.mac)
                                .font(.callout.bold())
                            Text(lDevice.mac)
                                .font(.callout)
                        }
                        HStack {
                            Text(Const.deviceName)
                                .font(.callout.bold())
                            Text(lDevice.name)
                                .font(.callout)
                        }
                    }
                }
            }
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
    }
    
    @ViewBuilder
    private var imageDevice: some View {
        iconImage(
            systemName: entity.type == .bluetooth ?
            Constants.bluetoothImage : Constants.wifiImage,
            color: Const.imageColor
        )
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
        if let device = entity as? BDevice {
            Group{
                switch device.rssi {
                case Int.min ..< -70:
                    Text(Const.distanceVeryFar.uppercased())
                case -70 ..< -50:
                    Text(Const.distanceFar.uppercased())
                case -50 ..< -30:
                    Text(Const.distanceNear.uppercased())
                case -30 ..< -10:
                    Text(Const.distanceVeryNear.uppercased())
                default:
                    Text(Const.distanceLessThan1m.uppercased())
                }
            }
            .font(.callout.bold())
        }
    }
}

//MARK: - Preview

#Preview {
    NavigationView {
        ScanDetailView(
            entity: LanDevice(
                ipAddress: "192.168.1.2",
                mac: "02:00:00:00:00:00",
                name: "iPhone"
            )
        )
    }
    NavigationView {
        ScanDetailView(
            entity: BDevice(
                name: "MacBook",
                uuid: UUID(),
                rssi: -23,
                state: .connected
            )
        )
    }
}
