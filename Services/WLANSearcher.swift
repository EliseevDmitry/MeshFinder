//
//  WLANSearcher.swift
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

//протокол внешнего доступа к методам сервиса (в т.ч. для тестирования)
protocol IWLANSearcher: AnyObject {
    var scanFinished: AnyPublisher<[LanDevice], Never> { get }
    var scanFailed: AnyPublisher<Error, Never> { get }
    func startScan()
    func stopScan()
}

//сервис сканирования wi-fi через библиотеку LanScan
final class WLANSearcher: NSObject {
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

extension WLANSearcher: IWLANSearcher {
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
        }
    }
    
    //успешное завершение сканирования
    func lanScanDidFinishScanning(with status: MMLanScannerStatus) {
        //плохой вариант
        DispatchQueue.main.asyncAfter(deadline: .now()+5) {
            self.scanFinishedSubject.send(self.devices)
        }
    }
    
    //ошибки сканирования
    func lanScanDidFailedToScan() {
        scanFailedSubject.send(MyCustomAlert.scanError)
    }
}
