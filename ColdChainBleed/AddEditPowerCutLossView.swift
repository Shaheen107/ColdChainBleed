
import SwiftUI

// ======================================================
// MARK: - Helpers
// ======================================================
fileprivate func fmt(_ d: Date) -> String {
    let f = DateFormatter()
    f.dateFormat = "yyyy-MM-dd"
    return f.string(from: d)
}

fileprivate func dateFrom(_ s: String) -> Date {
    let f = DateFormatter()
    f.dateFormat = "yyyy-MM-dd"
    return f.date(from: s) ?? Date()
}

// ======================================================
// MARK: - 1️⃣ Add/Edit Power Cut Loss
// ======================================================
struct AddEditPowerCutLossView: View {
    @EnvironmentObject var manager: PowerCutLossManager
    @Environment(\.dismiss) var dismiss
    
    let entryToEdit: PowerCutLossEntry?
    
    @State private var locationName = ""
    @State private var freezerUnitID = ""
    @State private var date = Date()
    @State private var duration = ""
    @State private var ambientTemp = ""
    @State private var category = ""
    @State private var tempRise = ""
    @State private var quantity = ""
    @State private var unitCost = ""
    @State private var lossValue = ""
    @State private var backup = false
    @State private var severity = ""
    @State private var action = ""
    @State private var verifiedBy = ""
    @State private var notes = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section("Location & Event") {
                    TextField("Location Name", text: $locationName)
                    TextField("Freezer Unit ID", text: $freezerUnitID)
                    DatePicker("Power Cut Date", selection: $date, displayedComponents: .date)
                    TextField("Duration (minutes)", text: $duration).keyboardType(.numberPad)
                }
                
                Section("Temperature Impact") {
                    TextField("Ambient Temp (°C)", text: $ambientTemp).keyboardType(.decimalPad)
                    TextField("Temp Rise (°C)", text: $tempRise).keyboardType(.decimalPad)
                    TextField("Product Category", text: $category)
                }
                
                Section("Loss") {
                    TextField("Affected Quantity", text: $quantity).keyboardType(.numberPad)
                    TextField("Unit Cost", text: $unitCost).keyboardType(.decimalPad)
                    TextField("Estimated Loss", text: $lossValue).keyboardType(.decimalPad)
                    Toggle("Backup Power Available", isOn: $backup)
                }
                
                Section("Assessment") {
                    TextField("Loss Severity", text: $severity)
                    TextField("Action Taken", text: $action)
                    TextField("Verified By", text: $verifiedBy)
                    TextField("Notes", text: $notes)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Power Cut Loss" : "Edit Power Cut Loss")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
            .onAppear(perform: populate)
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        locationName = e.locationName
        freezerUnitID = e.freezerUnitID
        date = dateFrom(e.powerCutDate)
        duration = "\(e.powerCutDurationMinutes)"
        ambientTemp = "\(e.ambientTemperatureC)"
        category = e.productCategory
        tempRise = "\(e.estimatedTemperatureRiseC)"
        quantity = "\(e.affectedStockQuantity)"
        unitCost = "\(e.unitCost)"
        lossValue = "\(e.estimatedLossValue)"
        backup = e.backupPowerAvailable
        severity = e.lossSeverity
        action = e.actionTaken
        verifiedBy = e.verifiedBy
        notes = e.notes
    }
    
    private func save() {
        let new = PowerCutLossEntry(
            id: entryToEdit?.id ?? UUID(),
            locationName: locationName,
            freezerUnitID: freezerUnitID,
            powerCutDate: fmt(date),
            powerCutDurationMinutes: Int(duration) ?? 0,
            ambientTemperatureC: Double(ambientTemp) ?? 0,
            productCategory: category,
            estimatedTemperatureRiseC: Double(tempRise) ?? 0,
            affectedStockQuantity: Int(quantity) ?? 0,
            unitCost: Double(unitCost) ?? 0,
            estimatedLossValue: Double(lossValue) ?? 0,
            backupPowerAvailable: backup,
            lossSeverity: severity,
            actionTaken: action,
            verifiedBy: verifiedBy,
            notes: notes
        )
        
        entryToEdit == nil ? manager.add(new) : manager.update(new)
        dismiss()
    }
}

// ======================================================
// MARK: - 2️⃣ Add/Edit Freezer Inefficiency
// ======================================================
struct AddEditFreezerInefficiencyView: View {
    @EnvironmentObject var manager: FreezerInefficiencyManager
    @Environment(\.dismiss) var dismiss
    
    let entryToEdit: FreezerInefficiencyEntry?
    
    @State private var freezerID = ""
    @State private var location = ""
    @State private var date = Date()
    @State private var avgTemp = ""
    @State private var targetTemp = ""
    @State private var compressorScore = ""
    @State private var seal = ""
    @State private var frost = ""
    @State private var energyVar = ""
    @State private var category = ""
    @State private var quantity = ""
    @State private var unitCost = ""
    @State private var lossValue = ""
    @State private var rating = ""
    @State private var action = ""
    @State private var technician = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section("Unit") {
                    TextField("Freezer ID", text: $freezerID)
                    TextField("Location", text: $location)
                    DatePicker("Inspection Date", selection: $date, displayedComponents: .date)
                }
                
                Section("Performance") {
                    TextField("Avg Temp (°C)", text: $avgTemp)
                    TextField("Target Temp (°C)", text: $targetTemp)
                    TextField("Compressor Score", text: $compressorScore)
                }
                
                Section("Condition") {
                    TextField("Door Seal", text: $seal)
                    TextField("Frost Level", text: $frost)
                    TextField("Energy Variance %", text: $energyVar)
                }
                
                Section("Loss") {
                    TextField("Category", text: $category)
                    TextField("Loss Quantity", text: $quantity)
                    TextField("Unit Cost", text: $unitCost)
                    TextField("Loss Value", text: $lossValue)
                }
                
                Section("Action") {
                    TextField("Efficiency Rating", text: $rating)
                    TextField("Recommended Action", text: $action)
                    TextField("Technician", text: $technician)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Inefficiency" : "Edit Inefficiency")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) { Button("Save") { save() } }
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
            }
            .onAppear(perform: populate)
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        freezerID = e.freezerUnitID
        location = e.locationName
        date = dateFrom(e.inspectionDate)
        avgTemp = "\(e.averageOperatingTempC)"
        targetTemp = "\(e.targetTemperatureC)"
        compressorScore = "\(e.compressorHealthScore)"
        seal = e.doorSealCondition
        frost = e.frostBuildUpLevel
        energyVar = "\(e.energyConsumptionVariance)"
        category = e.affectedProductCategory
        quantity = "\(e.gradualLossQuantity)"
        unitCost = "\(e.unitCost)"
        lossValue = "\(e.estimatedLossValue)"
        rating = e.efficiencyRating
        action = e.recommendedAction
        technician = e.technicianName
    }
    
    private func save() {
        let new = FreezerInefficiencyEntry(
            id: entryToEdit?.id ?? UUID(),
            freezerUnitID: freezerID,
            locationName: location,
            inspectionDate: fmt(date),
            averageOperatingTempC: Double(avgTemp) ?? 0,
            targetTemperatureC: Double(targetTemp) ?? 0,
            compressorHealthScore: Double(compressorScore) ?? 0,
            doorSealCondition: seal,
            frostBuildUpLevel: frost,
            energyConsumptionVariance: Double(energyVar) ?? 0,
            affectedProductCategory: category,
            gradualLossQuantity: Int(quantity) ?? 0,
            unitCost: Double(unitCost) ?? 0,
            estimatedLossValue: Double(lossValue) ?? 0,
            efficiencyRating: rating,
            recommendedAction: action,
            technicianName: technician
        )
        entryToEdit == nil ? manager.add(new) : manager.update(new)
        dismiss()
    }
}

// ======================================================
// MARK: - 3️⃣ Add/Edit Temperature Abuse Loss
// ======================================================
struct AddEditTemperatureAbuseLossView: View {
    @EnvironmentObject var manager: TemperatureAbuseLossManager
    @Environment(\.dismiss) var dismiss
    
    let entryToEdit: TemperatureAbuseLossEntry?
    
    @State private var date = Date()
    @State private var product = ""
    @State private var category = ""
    @State private var duration = ""
    @State private var peakTemp = ""
    @State private var safeTemp = ""
    @State private var quantity = ""
    @State private var unitCost = ""
    @State private var degradation = ""
    @State private var resaleAllowed = false
    @State private var discount = ""
    @State private var resaleQty = ""
    @State private var lossValue = ""
    @State private var cause = ""
    @State private var handledBy = ""
    @State private var notes = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section("Event") {
                    DatePicker("Date", selection: $date, displayedComponents: .date)
                    TextField("Product", text: $product)
                    TextField("Category", text: $category)
                }
                
                Section("Exposure") {
                    TextField("Duration (min)", text: $duration)
                    TextField("Peak Temp (°C)", text: $peakTemp)
                    TextField("Safe Temp (°C)", text: $safeTemp)
                }
                
                Section("Impact") {
                    TextField("Quantity", text: $quantity)
                    TextField("Unit Cost", text: $unitCost)
                    TextField("Degradation %", text: $degradation)
                }
                
                Section("Resale") {
                    Toggle("Resale Allowed", isOn: $resaleAllowed)
                    TextField("Discount %", text: $discount)
                    TextField("Resale Quantity", text: $resaleQty)
                    TextField("Loss Value", text: $lossValue)
                }
                
                Section("Notes") {
                    TextField("Cause", text: $cause)
                    TextField("Handled By", text: $handledBy)
                    TextField("Notes", text: $notes)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Temp Abuse" : "Edit Temp Abuse")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) { Button("Save") { save() } }
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
            }
            .onAppear(perform: populate)
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        date = dateFrom(e.eventDate)
        product = e.productName
        category = e.productCategory
        duration = "\(e.exposureDurationMinutes)"
        peakTemp = "\(e.peakTemperatureC)"
        safeTemp = "\(e.safeTemperatureThresholdC)"
        quantity = "\(e.quantityExposed)"
        unitCost = "\(e.unitCost)"
        degradation = "\(e.qualityDegradationPercent)"
        resaleAllowed = e.resaleAllowed
        discount = "\(e.resaleDiscountPercent)"
        resaleQty = "\(e.resaleQuantity)"
        lossValue = "\(e.estimatedLossValue)"
        cause = e.causeOfAbuse
        handledBy = e.handledBy
        notes = e.notes
    }
    
    private func save() {
        let new = TemperatureAbuseLossEntry(
            id: entryToEdit?.id ?? UUID(),
            eventDate: fmt(date),
            productName: product,
            productCategory: category,
            exposureDurationMinutes: Int(duration) ?? 0,
            peakTemperatureC: Double(peakTemp) ?? 0,
            safeTemperatureThresholdC: Double(safeTemp) ?? 0,
            quantityExposed: Int(quantity) ?? 0,
            unitCost: Double(unitCost) ?? 0,
            qualityDegradationPercent: Double(degradation) ?? 0,
            resaleAllowed: resaleAllowed,
            resaleDiscountPercent: Double(discount) ?? 0,
            resaleQuantity: Int(resaleQty) ?? 0,
            estimatedLossValue: Double(lossValue) ?? 0,
            causeOfAbuse: cause,
            handledBy: handledBy,
            notes: notes
        )
        entryToEdit == nil ? manager.add(new) : manager.update(new)
        dismiss()
    }
}

// ======================================================
// MARK: - 4️⃣ Add/Edit Partial Melt Resale
// ======================================================
struct AddEditPartialMeltResaleView: View {
    @EnvironmentObject var manager: PartialMeltResaleManager
    @Environment(\.dismiss) var dismiss
    
    let entryToEdit: PartialMeltResaleEntry?
    
    @State private var product = ""
    @State private var category = ""
    @State private var date = Date()
    @State private var severity = ""
    @State private var quantity = ""
    @State private var originalPrice = ""
    @State private var resalePrice = ""
    @State private var resaleQty = ""
    @State private var disclosure = false
    @State private var revenue = ""
    @State private var marginLoss = ""
    @State private var correction = false
    @State private var approvedBy = ""
    @State private var compliance = false
    @State private var notes = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section("Product") {
                    TextField("Product", text: $product)
                    TextField("Category", text: $category)
                    DatePicker("Incident Date", selection: $date, displayedComponents: .date)
                }
                
                Section("Melt") {
                    TextField("Severity", text: $severity)
                    TextField("Quantity", text: $quantity)
                }
                
                Section("Pricing") {
                    TextField("Original Price", text: $originalPrice)
                    TextField("Resale Price", text: $resalePrice)
                    TextField("Resale Quantity", text: $resaleQty)
                }
                
                Section("Compliance") {
                    Toggle("Disclosure Required", isOn: $disclosure)
                    Toggle("Storage Corrected", isOn: $correction)
                    Toggle("Compliance Checked", isOn: $compliance)
                }
                
                Section("Summary") {
                    TextField("Revenue", text: $revenue)
                    TextField("Margin Loss", text: $marginLoss)
                    TextField("Approved By", text: $approvedBy)
                    TextField("Notes", text: $notes)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Partial Melt" : "Edit Partial Melt")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) { Button("Save") { save() } }
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
            }
            .onAppear(perform: populate)
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        product = e.productName
        category = e.productCategory
        date = dateFrom(e.incidentDate)
        severity = e.meltSeverityLevel
        quantity = "\(e.quantityAffected)"
        originalPrice = "\(e.originalUnitPrice)"
        resalePrice = "\(e.resaleUnitPrice)"
        resaleQty = "\(e.resaleQuantity)"
        disclosure = e.customerDisclosureRequired
        revenue = "\(e.totalResaleRevenue)"
        marginLoss = "\(e.totalMarginLoss)"
        correction = e.storageCorrectionApplied
        approvedBy = e.approvedBy
        compliance = e.complianceChecked
        notes = e.notes
    }
    
    private func save() {
        let new = PartialMeltResaleEntry(
            id: entryToEdit?.id ?? UUID(),
            productName: product,
            productCategory: category,
            incidentDate: fmt(date),
            meltSeverityLevel: severity,
            quantityAffected: Int(quantity) ?? 0,
            originalUnitPrice: Double(originalPrice) ?? 0,
            resaleUnitPrice: Double(resalePrice) ?? 0,
            resaleQuantity: Int(resaleQty) ?? 0,
            customerDisclosureRequired: disclosure,
            totalResaleRevenue: Double(revenue) ?? 0,
            totalMarginLoss: Double(marginLoss) ?? 0,
            storageCorrectionApplied: correction,
            approvedBy: approvedBy,
            complianceChecked: compliance,
            notes: notes
        )
        entryToEdit == nil ? manager.add(new) : manager.update(new)
        dismiss()
    }
}
