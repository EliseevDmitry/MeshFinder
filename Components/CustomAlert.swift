//
//  CustomAlert.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 26.11.2025.
//

import SwiftUI

/// Протокол для сущности - которая тригерит кастомный Alert (и настраивает его внешний вид, сообщения, UI)
protocol AppAlert {
    var title: String { get }
    var subtitle: String { get }
    var buttons: AnyView { get }
}

enum MyCustomAlert: Error, AppAlert {
    case scanError, unknown, resetting, unsupported, unauthorized, poweredOff, fatalError, storageLoadError, storageSaveError
    case coreData(error: Error)
    case countInformation(count: Int, onOkPressed: () -> Void)
    
    var errorDescription: String? {
        switch self {
        case .scanError:
            "Во время сканирования Wi-Fi сети произошла ошибка!"
        case .countInformation:
            nil
        case .unknown:
            "Состояние Bluetooth пока не определено"
        case .resetting:
            "Bluetooth временно недоступен — система перезапускает стек"
        case .unsupported:
            "Устройство не поддерживает Bluetooth Low Energy"
        case .unauthorized:
            "Приложению запрещён доступ к Bluetooth"
        case .poweredOff:
            "Bluetooth выключен пользователем"
        case .fatalError:
            "fatalError - непредвиденная ошибка"
        case .coreData:
            "Core Data load error - локальное хранилище недоступно"
        case .storageLoadError:
            "Core Data load data error - произошла ошибка при загрузки данных"
        case .storageSaveError:
            "Core Data save data error - произошла ошибка при записи данных"
        }
    }
    
    var title: String {
        switch self {
            case .countInformation:
                return "Результат сканирования"
            case .scanError,
                 .unknown,
                 .resetting,
                 .unsupported,
                 .unauthorized,
                 .poweredOff,
                 .fatalError,
                 .coreData,
                 .storageLoadError,
                 .storageSaveError:
                return "Ошибка!"
            }
    }
    
    var subtitle: String {
        switch self {
        case .countInformation(let count, _):
            return "Количество найденных устройств \(count)"
        case .coreData(let error):
            return "\(self.errorDescription ?? "Error"), ошибка: \(error)"
        case .scanError,
             .unknown,
             .resetting,
             .unsupported,
             .unauthorized,
             .poweredOff,
             .fatalError,
             .storageLoadError,
             .storageSaveError:
            return self.errorDescription ?? "Error"
        }
    }
    
    var buttons: AnyView {
        AnyView(getButtonsForAlert)
    }
    
    @ViewBuilder var getButtonsForAlert: some View {
        switch self {
        case .countInformation(_, let onOKPressed):
            Button("Ok") {
                onOKPressed()
            }
        default:
            Button("OK", role: .cancel, action: {})
        }
    }
}
