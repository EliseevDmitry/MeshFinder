//
//  WLANSearcher.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

/*
 NSLocalNetworkUsageDescription - App requires network access to analyze the local network
 */

import Foundation

final class WLANSearcher: NSObject {
    
    private var devices: [LanDevice] = []
    var lanScanner: MMLANScanner!
    
    weak var delegate: WLANSearcherDelegate?
    
    override init() {
        super.init()
        self.lanScanner = MMLANScanner(delegate: self)
    }
    
    func startScan() {
        devices.removeAll()
        lanScanner.start()
    }
    
    func stopScan() {
        lanScanner.stop()
    }
}

extension WLANSearcher: MMLANScannerDelegate {
    
    func lanScanDidFindNewDevice(_ device: MMDevice!) {
        guard let device = device else { return }
        let newDevice = LanDevice(
            ipAddress: device.ipAddress ?? "Unavailable",
            mac: device.macAddress,
            name: device.hostname ?? "Unavailable"
        )
        
        if !devices.contains(where: { $0.ipAddress == newDevice.ipAddress }) {
            devices.append(newDevice)
            delegate?.didUpdateDevices(devices)
            print("Found new device: \(newDevice)")
        }
    }
    
    func lanScanDidFinishScanning(with status: MMLanScannerStatus) {
        print("Scan finished with status: \(status.rawValue)")
        delegate?.didUpdateDevices(devices)
    }
    
    func lanScanDidFailedToScan() {
        print("Scan failed")
    }
}

protocol WLANSearcherDelegate: AnyObject {
    func didUpdateDevices(_ devices: [LanDevice])
}
