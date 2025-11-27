//
//  ILanSearcher.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

/*
 Установить разрешение в *.plist
 
 NSLocalNetworkUsageDescription - App requires network access to analyze the local network
 
 LanScan не позволяет проверить разрешение NSLocalNetworkUsageDescription из-за ограничений iOS. Другие способы требуют отдельной сетевой реализации, поэтому не стал усложнять решение вне рамок ТЗ.
 */

import Foundation
import Combine

/// Протокол внешнего интерфейса сервиса LAN-сканирования.
protocol ILanSearcher: AnyObject {
    var scanFinished: AnyPublisher<[LanDevice], Never> { get }
    var scanFailed: AnyPublisher<Error, Never> { get }
    func startScan()
    func stopScan()
}

/// Сервис сканирования локальной сети (Wi-Fi) на основе библиотеки `MMLANScanner`
final class LanSearcher: NSObject {
    lazy var lanScanner: MMLANScanner = {
        MMLANScanner(delegate: self)
    }()
    private var devices: [LanDevice] = []
    private let scanFinishedSubject = PassthroughSubject<[LanDevice], Never>()
    var scanFinished: AnyPublisher<[LanDevice], Never> {
        scanFinishedSubject.eraseToAnyPublisher()
    }
    private let scanFailedSubject = PassthroughSubject<Error, Never>()
    var scanFailed: AnyPublisher<Error, Never> {
        scanFailedSubject.eraseToAnyPublisher()
    }
    
    override init() {
        super.init()
    }
}

// MARK: - ILanSearcher conformance

extension LanSearcher: ILanSearcher {
    func startScan() {
        devices.removeAll()
        lanScanner.start()
    }
    
    func stopScan() {
        lanScanner.stop()
    }
}

//MARK: - MMLANScannerDelegate conformance

extension LanSearcher: MMLANScannerDelegate {
    func lanScanDidFindNewDevice(_ device: MMDevice!) {
        guard let device = device else { return }
        let newDevice = createEntity(device: device)
        if !devices.contains(where: { $0.ipAddress == newDevice.ipAddress }) {
            devices.append(newDevice)
        }
    }
    
    func lanScanDidFinishScanning(with status: MMLanScannerStatus) {
        DispatchQueue.main.asyncAfter(deadline: .now() + Const.searchingTime) {
            self.scanFinishedSubject.send(self.devices)
        }
    }
    
    func lanScanDidFailedToScan() {
        scanFailedSubject.send(MyCustomAlert.scanError)
    }
}

//MARK: - Constants & Private helpers

extension LanSearcher {
    enum Const {
        static var unavailable = "Unavailable"
        static var searchingTime: TimeInterval = 5
    }
    
    private func createEntity(device: MMDevice) -> LanDevice {
        LanDevice(
            ipAddress: device.ipAddress ?? Const.unavailable,
            mac: device.macAddress ?? Const.unavailable,
            name: device.hostname ?? Const.unavailable
        )
    }
}
