//
//  Extension+Binding.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 26.11.2025.
//

import SwiftUI

extension Binding where Value == Bool {
    init<T>(value: Binding<T?>) {
        self.init {
            value.wrappedValue != nil
        } set: { newValue in
            if !newValue {
                value.wrappedValue = nil
            }
        }
    }
}
