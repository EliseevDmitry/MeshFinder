//
//  Extension+DateFormatter.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 27.11.2025.
//

import Foundation

extension DateFormatter {
    static let sectionHeader: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy - HH:mm:ss"
        formatter.locale = Locale.current
        return formatter
    }()
}
