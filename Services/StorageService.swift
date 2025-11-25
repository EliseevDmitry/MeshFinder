//
//  StorageService.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import Foundation
import CoreData

class DeviceStorage {
    private let persistentContainer: NSPersistentContainer
    
    init(container: NSPersistentContainer) {
        self.persistentContainer = container
    }
    
    // MARK: - Save Bluetooth Devices in Background
    
    func saveBluetoothDevices(_ devices: [BDevices], completion: ((Error?) -> Void)? = nil) {
        persistentContainer.performBackgroundTask { context in
            do {
                for device in devices {
                    let entity = BluetoothDeviceEntity(context: context)
                    entity.update(from: device)
                }
                try context.save()
                completion?(nil)
            } catch {
                completion?(error)
            }
        }
    }
    
    // MARK: - Save LAN Devices in Background
    
    func saveLanDevices(_ devices: [LanDevice], completion: ((Error?) -> Void)? = nil) {
        persistentContainer.performBackgroundTask { context in
            do {
                for device in devices {
                    let entity = LanDeviceEntity(context: context)
                    entity.update(from: device)
                }
                try context.save()
                completion?(nil)
            } catch {
                completion?(error)
            }
        }
    }
    
    // MARK: - Fetch Unified Devices in Background
    
    func fetchAllDevices(completion: @escaping (Result<[IDeviceProtocol], Error>) -> Void) {
        persistentContainer.performBackgroundTask { context in
            do {
                let btEntities = try context.fetch(BluetoothDeviceEntity.fetchRequest())
                let lanEntities = try context.fetch(LanDeviceEntity.fetchRequest())
                
                let btDevices = btEntities.map { $0.toBDevice() as IDeviceProtocol }
                let lanDevices = lanEntities.map { $0.toLanDevice() as IDeviceProtocol }
                
                let allDevices = btDevices + lanDevices
                completion(.success(allDevices))
            } catch {
                completion(.failure(error))
            }
        }
    }
}
