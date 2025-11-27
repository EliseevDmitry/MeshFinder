//
//  ScanHistoryViewModel.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 27.11.2025.
//

import Foundation
import Combine

/// Фильтры по дате для отображения устройств в локальном хранилище
enum DateFilter {
    case all
    case last1Minute
    case last5Minute
    case tomorrow
    
    var timeInterval: TimeInterval {
        switch self {
        case .all:
            0
        case .last1Minute:
            -60
        case .last5Minute:
            (-5 * 60)
        case .tomorrow:
            0
        }
    }
}

/// ViewModel для отображения истории сканирования и ее фильтрации по имени и дате
final class ScanHistoryViewModel: ObservableObject {
    @Published var visibleSections: [SectionItem] = []
    @Published var searchText: String = ""
    @Published var dateFilter: DateFilter = .all
    @Published var alertMessage: MyCustomAlert? = nil
    private var allDevices: [any IDeviceProtocol] = []
    private let storage: IDeviceStorage
    private var cancellables: Set<AnyCancellable> = []
    
    init(
        storage: IDeviceStorage = ServiceLocator.shared.storage
    ) {
        self.storage = storage
        setupFilters()
        loadData()
    }
}

//MARK: - Public functions

extension ScanHistoryViewModel {
    func updateData() {
        Task {
            do {
                let devices = try await storage.getAllDevices()
                await MainActor.run {
                    allDevices.append(contentsOf: devices.filter { device in
                        !allDevices.contains(where: { $0.id == device.id })
                    })
                    applyFilters()
                }
            } catch {
                alertMessage = .storageLoadError
            }
        }
    }
}

//MARK: - Private functions

extension ScanHistoryViewModel {
    private func setupFilters() {
        $searchText
            .combineLatest($dateFilter)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _, _ in
                self?.applyFilters()
            }
            .store(in: &cancellables)
    }
    
    private func loadData() {
        Task {
            do {
                let devices = try await storage.getAllDevices()
                self.allDevices = devices
                await MainActor.run {
                    self.applyFilters()
                }
            } catch {
                alertMessage = .storageLoadError
            }
        }
    }
    
    private func applyFilters() {
        let now = Date()
        let filteredByDate = filteredByDate(currentDate: now)
        let filteredByName = searchText.isEmpty
        ? filteredByDate
        : filteredByDate.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        let grouped = Dictionary(grouping: filteredByName) { ($0.date ?? .now) }
        visibleSections = grouped
            .map { SectionItem(date: $0.key, devices: $0.value) }
            .sorted { $0.date > $1.date }
    }
    
    private func filteredByDate(currentDate: Date) -> [any IDeviceProtocol] {
        return allDevices.filter { device in
            guard let date = device.date else { return false }
            switch dateFilter {
            case .all:
                return true
            case .tomorrow:
                return Calendar.current.isDateInTomorrow(date)
            case .last1Minute:
                return date >= currentDate.addingTimeInterval(DateFilter.last1Minute.timeInterval)
            case .last5Minute:
                return date >= currentDate.addingTimeInterval(DateFilter.last5Minute.timeInterval)
            }
        }
    }
}
