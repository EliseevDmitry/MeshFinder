//
//  Extension+View.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 26.11.2025.
//

import SwiftUI

extension View {
    func showCustomAlert<T: AppAlert>(alert: Binding<T?>) -> some View {
        self
            .alert(alert.wrappedValue?.title ?? Constants.error, isPresented: Binding(value: alert)) {
                alert.wrappedValue?.buttons
            } message: {
                if let subtitle = alert.wrappedValue?.subtitle {
                    Text(subtitle)
                }
            }
    }
}
