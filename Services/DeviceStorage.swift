//
//  DeviceStorage.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import Foundation
import CoreData

/// Протокол внешнего интерфейса сервиса хранения данных в CoreData.
protocol IDeviceStorage {
    func getAllDevices() async throws -> [any IDeviceProtocol]
    func saveBDevices(bluetooth devices: [BDevice]) async throws
    func saveLDevices(lan devices: [LanDevice]) async throws
}

/// Сервис Create/Read локального Storage
final class DeviceStorage {
    private let persistentContainer: NSPersistentContainer
    
    init(container: NSPersistentContainer) {
        self.persistentContainer = container
    }
}

// MARK: - IDeviceStorage conformance

extension DeviceStorage: IDeviceStorage {
    func getAllDevices() async throws -> [any IDeviceProtocol] {
        try await fetchAllDevices()
    }
    
    func saveBDevices(bluetooth devices: [BDevice]) async throws {
        try await saveBluetoothDevices(devices)
    }
    
    func saveLDevices(lan devices: [LanDevice]) async throws {
        try await saveLanDevices(devices)
    }
}

//MARK: - Private functions

extension DeviceStorage {
    private func fetchAllDevices() async throws -> [any IDeviceProtocol] {
        try await withCheckedThrowingContinuation { continuation in
            persistentContainer.performBackgroundTask { context in
                do {
                    let bEntities = try context.fetch(BluetoothDeviceEntity.fetchRequest())
                    let lEntities = try context.fetch(LanDeviceEntity.fetchRequest())
                    let bDevices = bEntities.map { $0.toBDevice() as any IDeviceProtocol }
                    let lDevices = lEntities.map { $0.toLanDevice() as any IDeviceProtocol }
                    let allDevices = bDevices + lDevices
                    DispatchQueue.main.async {
                        continuation.resume(returning: allDevices)
                    }
                } catch {
                    DispatchQueue.main.async {
                        continuation.resume(throwing: error)
                    }
                }
            }
        }
    }
    
    private func saveBluetoothDevices(_ devices: [BDevice]) async throws {
        let date = Date()
        try await withCheckedThrowingContinuation { continuation in
            persistentContainer.performBackgroundTask { context in
                do {
                    for device in devices {
                        let entity = BluetoothDeviceEntity(context: context)
                        entity.update(from: device, date: date)
                    }
                    
                    try context.save()
                    continuation.resume()
                } catch {
                    continuation.resume(throwing: error)
                }
            }
        }
    }
    
    private func saveLanDevices(_ devices: [LanDevice]) async throws {
        let date = Date()
        try await withCheckedThrowingContinuation { continuation in
            persistentContainer.performBackgroundTask { context in
                do {
                    for device in devices {
                        let entity = LanDeviceEntity(context: context)
                        entity.update(from: device, date: date)
                    }
                    try context.save()
                    continuation.resume()
                } catch {
                    continuation.resume(throwing: error)
                }
            }
        }
    }
}
