//
//  ScanHistoryView.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 26.11.2025.
//

import SwiftUI

//MARK: - View

struct ScanHistoryView: View {
    @StateObject private var viewModel = ScanHistoryViewModel()
    @State private var shouldUpdate = false
    var body: some View {
        VStack{
            SearchBarView(searchText: $viewModel.searchText)
            datePicker
            listItems
        }
        .navigationTitle(Const.title)
        .showCustomAlert(alert: Binding(projectedValue: $viewModel.alertMessage))
        .onAppear {
            if shouldUpdate {
                viewModel.updateData()
                shouldUpdate = false
            }
        }
        .onDisappear {
            shouldUpdate = true
        }
    }
    
}

//MARK: - Constants & Private helpers

extension ScanHistoryView {
    enum Const {
        static let title = "ScanHistory:"
        static let namePicker = "Date Filter"
        static let allSection = "All"
        static let oneMSection = "1m"
        static let fiveMSection = "5m"
        static let tomorrowMSection = "Tomorrow"
        static let paddingH: CGFloat = 16
    }
    
    private var datePicker: some View {
        Picker(Const.namePicker, selection: $viewModel.dateFilter) {
            Text(Const.allSection).tag(DateFilter.all)
            Text(Const.oneMSection).tag(DateFilter.last1Minute)
            Text(Const.fiveMSection).tag(DateFilter.last5Minute)
            Text(Const.tomorrowMSection).tag(DateFilter.tomorrow)
        }
        .pickerStyle(.segmented)
        .padding(.horizontal, Const.paddingH)
    }
    
    private var listItems: some View {
        List {
            ForEach(viewModel.visibleSections) { section in
                Section(header: Text(DateFormatter.sectionHeader.string(from: section.date))) {
                    ForEach(section.devices, id: \.id) { device in
                        WirelessDevice(entity: device)
                    }
                }
            }
        }
        .listStyle(.grouped)
    }
}

//MARK: - Preview

#Preview {
    NavigationView {
        ScanHistoryView()
    }
}
