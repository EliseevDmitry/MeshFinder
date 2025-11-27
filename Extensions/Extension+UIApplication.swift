//
//  Extension+UIApplication.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 27.11.2025.
//

import Foundation
import SwiftUI

/// Cкрывает клавиатуру при отсутствии редактирования в TextField
extension UIApplication {
    func endEditing(){
        sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}
