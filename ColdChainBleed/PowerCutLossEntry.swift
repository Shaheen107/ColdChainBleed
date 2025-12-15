

import Foundation
import SwiftUI
import Combine

// ======================================================
// MARK: - 1️⃣ Power Cut Loss Entry
// ======================================================
struct PowerCutLossEntry: Identifiable, Codable {
    var id = UUID()
    
    var locationName: String
    var freezerUnitID: String
    var powerCutDate: String
    var powerCutDurationMinutes: Int
    var ambientTemperatureC: Double
    var productCategory: String          // Ice cream, Dairy, Frozen veg
    var estimatedTemperatureRiseC: Double
    var affectedStockQuantity: Int
    var unitCost: Double
    var estimatedLossValue: Double
    var backupPowerAvailable: Bool
    var lossSeverity: String             // Low / Medium / High
    var actionTaken: String
    var verifiedBy: String
    var notes: String
}

// ======================================================
// MARK: - 2️⃣ Freezer Inefficiency Loss Entry
// ======================================================
struct FreezerInefficiencyEntry: Identifiable, Codable {
    var id = UUID()
    
    var freezerUnitID: String
    var locationName: String
    var inspectionDate: String
    var averageOperatingTempC: Double
    var targetTemperatureC: Double
    var compressorHealthScore: Double
    var doorSealCondition: String
    var frostBuildUpLevel: String
    var energyConsumptionVariance: Double
    var affectedProductCategory: String
    var gradualLossQuantity: Int
    var unitCost: Double
    var estimatedLossValue: Double
    var efficiencyRating: String         // Good / Fair / Poor
    var recommendedAction: String
    var technicianName: String
}

// ======================================================
// MARK: - 3️⃣ Temperature Abuse Loss Entry
// ======================================================
struct TemperatureAbuseLossEntry: Identifiable, Codable {
    var id = UUID()
    
    var eventDate: String
    var productName: String
    var productCategory: String
    var exposureDurationMinutes: Int
    var peakTemperatureC: Double
    var safeTemperatureThresholdC: Double
    var quantityExposed: Int
    var unitCost: Double
    var qualityDegradationPercent: Double
    var resaleAllowed: Bool
    var resaleDiscountPercent: Double
    var resaleQuantity: Int
    var estimatedLossValue: Double
    var causeOfAbuse: String
    var handledBy: String
    var notes: String
}

// ======================================================
// MARK: - 4️⃣ Partial Melt Resale Loss Entry
// ======================================================
struct PartialMeltResaleEntry: Identifiable, Codable {
    var id = UUID()
    
    var productName: String
    var productCategory: String
    var incidentDate: String
    var meltSeverityLevel: String         // Mild / Moderate / Severe
    var quantityAffected: Int
    var originalUnitPrice: Double
    var resaleUnitPrice: Double
    var resaleQuantity: Int
    var customerDisclosureRequired: Bool
    var totalResaleRevenue: Double
    var totalMarginLoss: Double
    var storageCorrectionApplied: Bool
    var approvedBy: String
    var complianceChecked: Bool
    var notes: String
}

// ======================================================
// MARK: - 1️⃣ Power Cut Loss Manager
// ======================================================
class PowerCutLossManager: ObservableObject {
    @Published var entries: [PowerCutLossEntry] = [] {
        didSet { save() }
    }
    private let key = "PowerCutLossEntries"
    
    init() {
        load()
        if entries.isEmpty {
            entries = [
                PowerCutLossEntry(
                    locationName: "Downtown Outlet",
                    freezerUnitID: "FZ-01",
                    powerCutDate: "2025-05-01",
                    powerCutDurationMinutes: 95,
                    ambientTemperatureC: 32,
                    productCategory: "Ice Cream",
                    estimatedTemperatureRiseC: 6.5,
                    affectedStockQuantity: 120,
                    unitCost: 2.8,
                    estimatedLossValue: 336,
                    backupPowerAvailable: false,
                    lossSeverity: "High",
                    actionTaken: "Disposed affected stock",
                    verifiedBy: "Store Manager",
                    notes: "Unexpected city outage."
                ),
                PowerCutLossEntry(
                    locationName: "Mall Kiosk",
                    freezerUnitID: "FZ-03",
                    powerCutDate: "2025-04-27",
                    powerCutDurationMinutes: 40,
                    ambientTemperatureC: 29,
                    productCategory: "Frozen Desserts",
                    estimatedTemperatureRiseC: 3.2,
                    affectedStockQuantity: 60,
                    unitCost: 3.1,
                    estimatedLossValue: 186,
                    backupPowerAvailable: true,
                    lossSeverity: "Medium",
                    actionTaken: "Discounted resale",
                    verifiedBy: "Area Supervisor",
                    notes: "Backup started late."
                )
            ]
        }
    }
    
    func add(_ e: PowerCutLossEntry) { entries.append(e) }
    func update(_ e: PowerCutLossEntry) {
        if let i = entries.firstIndex(where: { $0.id == e.id }) { entries[i] = e }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func save() {
        if let d = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(d, forKey: key)
        }
    }
    private func load() {
        if let d = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([PowerCutLossEntry].self, from: d) {
            entries = decoded
        }
    }
}

// ======================================================
// MARK: - 2️⃣ Freezer Inefficiency Manager
// ======================================================
class FreezerInefficiencyManager: ObservableObject {
    @Published var entries: [FreezerInefficiencyEntry] = [] {
        didSet { save() }
    }
    private let key = "FreezerInefficiencyEntries"
    
    init() {
        load()
        if entries.isEmpty {
            entries = [
                FreezerInefficiencyEntry(
                    freezerUnitID: "FZ-02",
                    locationName: "Central Warehouse",
                    inspectionDate: "2025-04-20",
                    averageOperatingTempC: -12,
                    targetTemperatureC: -18,
                    compressorHealthScore: 62,
                    doorSealCondition: "Worn",
                    frostBuildUpLevel: "High",
                    energyConsumptionVariance: 18,
                    affectedProductCategory: "Frozen Meals",
                    gradualLossQuantity: 90,
                    unitCost: 4.5,
                    estimatedLossValue: 405,
                    efficiencyRating: "Poor",
                    recommendedAction: "Seal replacement",
                    technicianName: "ColdTech Services"
                ),
                FreezerInefficiencyEntry(
                    freezerUnitID: "FZ-05",
                    locationName: "Retail Outlet A",
                    inspectionDate: "2025-04-28",
                    averageOperatingTempC: -16,
                    targetTemperatureC: -18,
                    compressorHealthScore: 78,
                    doorSealCondition: "Fair",
                    frostBuildUpLevel: "Medium",
                    energyConsumptionVariance: 9,
                    affectedProductCategory: "Ice Cream",
                    gradualLossQuantity: 40,
                    unitCost: 3.2,
                    estimatedLossValue: 128,
                    efficiencyRating: "Fair",
                    recommendedAction: "Defrost cycle",
                    technicianName: "Internal Maintenance"
                )
            ]
        }
    }
    
    func add(_ e: FreezerInefficiencyEntry) { entries.append(e) }
    func update(_ e: FreezerInefficiencyEntry) {
        if let i = entries.firstIndex(where: { $0.id == e.id }) { entries[i] = e }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func save() {
        if let d = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(d, forKey: key)
        }
    }
    private func load() {
        if let d = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([FreezerInefficiencyEntry].self, from: d) {
            entries = decoded
        }
    }
}

// ======================================================
// MARK: - 3️⃣ Temperature Abuse Loss Manager
// ======================================================
class TemperatureAbuseLossManager: ObservableObject {
    @Published var entries: [TemperatureAbuseLossEntry] = [] {
        didSet { save() }
    }
    private let key = "TemperatureAbuseLossEntries"
    
    init() {
        load()
        if entries.isEmpty {
            entries = [
                TemperatureAbuseLossEntry(
                    eventDate: "2025-05-02",
                    productName: "Vanilla Ice Cream Tub",
                    productCategory: "Ice Cream",
                    exposureDurationMinutes: 25,
                    peakTemperatureC: -4,
                    safeTemperatureThresholdC: -18,
                    quantityExposed: 80,
                    unitCost: 3.5,
                    qualityDegradationPercent: 35,
                    resaleAllowed: true,
                    resaleDiscountPercent: 40,
                    resaleQuantity: 40,
                    estimatedLossValue: 168,
                    causeOfAbuse: "Loading delay",
                    handledBy: "Warehouse Staff",
                    notes: "Dock congestion caused delay."
                ),
                TemperatureAbuseLossEntry(
                    eventDate: "2025-04-29",
                    productName: "Frozen Cheese Pack",
                    productCategory: "Dairy",
                    exposureDurationMinutes: 15,
                    peakTemperatureC: -6,
                    safeTemperatureThresholdC: -12,
                    quantityExposed: 50,
                    unitCost: 5.2,
                    qualityDegradationPercent: 20,
                    resaleAllowed: true,
                    resaleDiscountPercent: 25,
                    resaleQuantity: 30,
                    estimatedLossValue: 78,
                    causeOfAbuse: "Door left open",
                    handledBy: "Store Staff",
                    notes: "Training required."
                )
            ]
        }
    }
    
    func add(_ e: TemperatureAbuseLossEntry) { entries.append(e) }
    func update(_ e: TemperatureAbuseLossEntry) {
        if let i = entries.firstIndex(where: { $0.id == e.id }) { entries[i] = e }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func save() {
        if let d = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(d, forKey: key)
        }
    }
    private func load() {
        if let d = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([TemperatureAbuseLossEntry].self, from: d) {
            entries = decoded
        }
    }
}

// ======================================================
// MARK: - 4️⃣ Partial Melt Resale Manager
// ======================================================
class PartialMeltResaleManager: ObservableObject {
    @Published var entries: [PartialMeltResaleEntry] = [] {
        didSet { save() }
    }
    private let key = "PartialMeltResaleEntries"
    
    init() {
        load()
        if entries.isEmpty {
            entries = [
                PartialMeltResaleEntry(
                    productName: "Chocolate Ice Cream Bar",
                    productCategory: "Ice Cream",
                    incidentDate: "2025-05-01",
                    meltSeverityLevel: "Moderate",
                    quantityAffected: 70,
                    originalUnitPrice: 2.5,
                    resaleUnitPrice: 1.4,
                    resaleQuantity: 45,
                    customerDisclosureRequired: true,
                    totalResaleRevenue: 63,
                    totalMarginLoss: 112,
                    storageCorrectionApplied: true,
                    approvedBy: "Quality Manager",
                    complianceChecked: true,
                    notes: "Labelled and sold same day."
                ),
                PartialMeltResaleEntry(
                    productName: "Frozen Yogurt Cup",
                    productCategory: "Dairy",
                    incidentDate: "2025-04-26",
                    meltSeverityLevel: "Mild",
                    quantityAffected: 40,
                    originalUnitPrice: 2.2,
                    resaleUnitPrice: 1.8,
                    resaleQuantity: 30,
                    customerDisclosureRequired: false,
                    totalResaleRevenue: 54,
                    totalMarginLoss: 32,
                    storageCorrectionApplied: true,
                    approvedBy: "Store Lead",
                    complianceChecked: true,
                    notes: "Minor texture change only."
                )
            ]
        }
    }
    
    func add(_ e: PartialMeltResaleEntry) { entries.append(e) }
    func update(_ e: PartialMeltResaleEntry) {
        if let i = entries.firstIndex(where: { $0.id == e.id }) { entries[i] = e }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func save() {
        if let d = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(d, forKey: key)
        }
    }
    private func load() {
        if let d = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([PartialMeltResaleEntry].self, from: d) {
            entries = decoded
        }
    }
}
