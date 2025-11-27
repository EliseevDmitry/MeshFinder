//
//  ServiceLocator.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 27.11.2025.
//

import Foundation
import CoreData

/// ServiceLocator для глобального доступа к IDeviceStorage во всем приложении
protocol IServiceLocator {
    var storage: IDeviceStorage { get }
}

final class ServiceLocator: IServiceLocator {
    static let shared = ServiceLocator()
    let storage: IDeviceStorage
    
    private init(
        storage: IDeviceStorage = DeviceStorage(
            container: {
                let container = NSPersistentContainer(name: "ConnectedDevices")
                container.loadPersistentStores { storeDescription, error in
        if let error = error {
        _ = MyCustomAlert.coreData(error: error)
    }}
                return container}())
    ) {
        self.storage = storage
    }
}
