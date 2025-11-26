//
//  CustomAlert.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 26.11.2025.
//

import SwiftUI

//
protocol AppAlert {
    var title: String { get }
    var subtitle: String { get }
    var buttons: AnyView { get }
}

//
enum MyCustomAlert: Error, AppAlert {
    case scanError, unknown, resetting, unsupported, unauthorized, poweredOff, fatalError
    case countInformation(count: Int, onOkPressed: () -> Void)
    
    var errorDescription: String? {
        switch self {
        case .scanError:
            "Во время сканирования Wi-Fi сети произошла ошибка!"
        case .countInformation(_, _):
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
        }
    }
    
    var title: String {
        switch self {
        case .scanError:
            "Ошибка!"
        case .unknown:
            "Ошибка!"
        case .resetting:
            "Ошибка!"
        case .unsupported:
            "Ошибка!"
        case .unauthorized:
            "Ошибка!"
        case .poweredOff:
            "Ошибка!"
        case .fatalError:
            "Ошибка!"
        case .countInformation(_, _):
            "Результат сканирования"
        }
        
    }
    
    var subtitle: String {
        switch self {
        case .scanError:
            self.errorDescription ?? "Error"
        case .unknown:
            self.errorDescription ?? "Error"
        case .resetting:
            self.errorDescription ?? "Error"
        case .unsupported:
            self.errorDescription ?? "Error"
        case .unauthorized:
            self.errorDescription ?? "Error"
        case .poweredOff:
            self.errorDescription ?? "Error"
        case .fatalError:
            self.errorDescription ?? "Error"
        case .countInformation(let count, _):
            "Количество найденных устройств \(count)"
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

