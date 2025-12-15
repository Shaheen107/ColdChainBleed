import SwiftUI

// ======================================================
// MARK: - 🎨 Cold Chain Color Palette
// ======================================================
extension Color {
    static let coldBg = Color(hex: "0B132B")
    static let coldCard = Color(hex: "1C2541")
    static let coldBlue = Color(hex: "3A86FF")
    static let iceTeal = Color(hex: "4D96FF")
    static let frostGreen = Color(hex: "38E4AE")
    static let alertRed = Color(hex: "FF6B6B")
    static let mutedCold = Color(hex: "9AA5B1")
    
    init(hex: String) {
        let scanner = Scanner(string: hex.replacingOccurrences(of: "#", with: ""))
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)
        self.init(
            red: Double((rgb >> 16) & 0xFF) / 255,
            green: Double((rgb >> 8) & 0xFF) / 255,
            blue: Double(rgb & 0xFF) / 255
        )
    }
}

// ======================================================
// MARK: - 🔧 UI Helpers
// ======================================================
struct ColdCard<Content: View>: View {
    let gradient: [Color]
    let content: Content
    
    init(gradient: [Color], @ViewBuilder content: () -> Content) {
        self.gradient = gradient
        self.content = content()
    }
    
    var body: some View {
        VStack(spacing: 0) { content }
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.coldCard)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(
                                LinearGradient(colors: gradient.map { $0.opacity(0.35) },
                                               startPoint: .topLeading,
                                               endPoint: .bottomTrailing),
                                lineWidth: 1
                            )
                    )
            )
            .shadow(color: gradient.first!.opacity(0.2), radius: 10, y: 6)
    }
}

struct ColdHeader: View {
    let title: String
    let subtitle: String
    let icon: String
    let gradient: [Color]
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(colors: gradient, startPoint: .topLeading, endPoint: .bottomTrailing)
                .frame(height: 90)
            
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title).font(.headline).foregroundColor(.white)
                    Text(subtitle).font(.caption).foregroundColor(.white.opacity(0.85))
                }
                Spacer()
                Image(systemName: icon)
                    .font(.system(size: 36))
                    .foregroundColor(.white.opacity(0.2))
            }
            .padding()
        }
    }
}

struct ColdStatRow: View {
    let items: [(String, String, Color)]
    
    var body: some View {
        HStack {
            ForEach(items.indices, id: \.self) { i in
                VStack {
                    Text(items[i].1)
                        .font(.title3.bold())
                        .foregroundColor(items[i].2)
                    Text(items[i].0)
                        .font(.caption)
                        .foregroundColor(.mutedCold)
                }
                .frame(maxWidth: .infinity)
            }
        }
        .padding(.vertical, 14)
    }
}

struct ColdDetailRow: View {
    let icon: String
    let label: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 24)
            Text(label).foregroundColor(.mutedCold).font(.caption)
            Spacer()
            Text(value).foregroundColor(.white).font(.subheadline.bold())
        }
        .padding(.horizontal)
        .padding(.vertical, 6)
    }
}

struct ColdFooter: View {
    let text: String
    let gradient: [Color]
    
    var body: some View {
        HStack {
            Image(systemName: "checkmark.seal.fill")
                .foregroundColor(gradient.first!)
            Text(text).foregroundColor(.mutedCold).font(.caption)
            Spacer()
        }
        .padding()
        .background(LinearGradient(colors: gradient.map{$0.opacity(0.12)}, startPoint: .leading, endPoint: .trailing))
    }
}

// ======================================================
// MARK: - 🗑️ Delete Menu Helper
// ======================================================
func deleteMenu<Entry: Identifiable>(
    entry: Entry,
    entries: [Entry],
    delete: @escaping (IndexSet) -> Void
) -> some View {
    Button(role: .destructive) {
        withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
            if let i = entries.firstIndex(where: { $0.id == entry.id }) {
                delete(IndexSet(integer: i))
            }
        }
    } label: {
        Label("Delete", systemImage: "trash.fill")
    }
}

// ======================================================
// MARK: - 1️⃣ Power Cut Loss List
// ======================================================
struct PowerCutLossListView: View {
    @EnvironmentObject var manager: PowerCutLossManager
    @State private var showAdd = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.coldBg.ignoresSafeArea()
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(manager.entries) { e in
                            NavigationLink {
                                AddEditPowerCutLossView(entryToEdit: e)
                                    .environmentObject(manager)
                            } label: {
                                ColdCard(gradient: [.coldBlue, .iceTeal]) {
                                    ColdHeader(
                                        title: e.locationName,
                                        subtitle: e.productCategory,
                                        icon: "bolt.fill",
                                        gradient: [.coldBlue, .iceTeal]
                                    )
                                    ColdStatRow(items: [
                                        ("Minutes", "\(e.powerCutDurationMinutes)", .coldBlue),
                                        ("Qty", "\(e.affectedStockQuantity)", .iceTeal),
                                        ("Loss", "₹\(Int(e.estimatedLossValue))", .alertRed)
                                    ])
                                    ColdDetailRow(icon: "thermometer", label: "Temp Rise", value: "\(e.estimatedTemperatureRiseC)°C", color: .frostGreen)
                                    ColdFooter(text: e.lossSeverity, gradient: [.coldBlue, .iceTeal])
                                }
                                .contextMenu {
                                    deleteMenu(entry: e, entries: manager.entries, delete: manager.deleteItem)
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Power Cut Loss")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { showAdd = true } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundColor(.coldBlue)
                    }
                }
            }
            .sheet(isPresented: $showAdd) {
                AddEditPowerCutLossView(entryToEdit: nil)
                    .environmentObject(manager)
            }
        }
    }
}


// ======================================================
// MARK: - 2️⃣ Freezer Inefficiency List
// ======================================================
struct FreezerInefficiencyListView: View {
    @EnvironmentObject var manager: FreezerInefficiencyManager
    @State private var showAdd = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.coldBg.ignoresSafeArea()
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(manager.entries) { e in
                            NavigationLink {
                                AddEditFreezerInefficiencyView(entryToEdit: e)
                                    .environmentObject(manager)
                            } label: {
                                ColdCard(gradient: [.iceTeal, .frostGreen]) {
                                    ColdHeader(
                                        title: e.freezerUnitID,
                                        subtitle: e.locationName,
                                        icon: "snowflake",
                                        gradient: [.iceTeal, .frostGreen]
                                    )
                                    
                                    ColdStatRow(items: [
                                        ("Avg °C", "\(Int(e.averageOperatingTempC))", .iceTeal),
                                        ("Target °C", "\(Int(e.targetTemperatureC))", .frostGreen),
                                        ("Loss", "₹\(Int(e.estimatedLossValue))", .alertRed)
                                    ])
                                    
                                    ColdDetailRow(
                                        icon: "gearshape.fill",
                                        label: "Compressor",
                                        value: "\(Int(e.compressorHealthScore))%",
                                        color: .coldBlue
                                    )
                                    
                                    ColdDetailRow(
                                        icon: "door.left.hand.open",
                                        label: "Seal",
                                        value: e.doorSealCondition,
                                        color: .frostGreen
                                    )
                                    
                                    ColdFooter(
                                        text: e.efficiencyRating,
                                        gradient: [.iceTeal, .frostGreen]
                                    )
                                }
                                .contextMenu {
                                    deleteMenu(
                                        entry: e,
                                        entries: manager.entries,
                                        delete: manager.deleteItem
                                    )
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Freezer Efficiency")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { showAdd = true } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundColor(.iceTeal)
                    }
                }
            }
            .sheet(isPresented: $showAdd) {
                AddEditFreezerInefficiencyView(entryToEdit: nil)
                    .environmentObject(manager)
            }
        }
    }
}

// ======================================================
// MARK: - 3️⃣ Temperature Abuse Loss List
// ======================================================
struct TemperatureAbuseLossListView: View {
    @EnvironmentObject var manager: TemperatureAbuseLossManager
    @State private var showAdd = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.coldBg.ignoresSafeArea()
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(manager.entries) { e in
                            NavigationLink {
                                AddEditTemperatureAbuseLossView(entryToEdit: e)
                                    .environmentObject(manager)
                            } label: {
                                ColdCard(gradient: [.alertRed, .coldBlue]) {
                                    ColdHeader(
                                        title: e.productName,
                                        subtitle: e.productCategory,
                                        icon: "thermometer.sun.fill",
                                        gradient: [.alertRed, .coldBlue]
                                    )
                                    
                                    ColdStatRow(items: [
                                        ("Peak °C", "\(Int(e.peakTemperatureC))", .alertRed),
                                        ("Exposed", "\(e.quantityExposed)", .coldBlue),
                                        ("Loss", "₹\(Int(e.estimatedLossValue))", .alertRed)
                                    ])
                                    
                                    ColdDetailRow(
                                        icon: "clock.fill",
                                        label: "Duration",
                                        value: "\(e.exposureDurationMinutes) min",
                                        color: .iceTeal
                                    )
                                    
                                    ColdDetailRow(
                                        icon: "exclamationmark.triangle.fill",
                                        label: "Cause",
                                        value: e.causeOfAbuse,
                                        color: .alertRed
                                    )
                                    
                                    ColdFooter(
                                        text: e.resaleAllowed ? "Resale Allowed" : "Disposed",
                                        gradient: [.alertRed, .coldBlue]
                                    )
                                }
                                .contextMenu {
                                    deleteMenu(
                                        entry: e,
                                        entries: manager.entries,
                                        delete: manager.deleteItem
                                    )
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Temp Abuse")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { showAdd = true } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundColor(.alertRed)
                    }
                }
            }
            .sheet(isPresented: $showAdd) {
                AddEditTemperatureAbuseLossView(entryToEdit: nil)
                    .environmentObject(manager)
            }
        }
    }
}

// ======================================================
// MARK: - 4️⃣ Partial Melt Resale List
// ======================================================
struct PartialMeltResaleListView: View {
    @EnvironmentObject var manager: PartialMeltResaleManager
    @State private var showAdd = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.coldBg.ignoresSafeArea()
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(manager.entries) { e in
                            NavigationLink {
                                AddEditPartialMeltResaleView(entryToEdit: e)
                                    .environmentObject(manager)
                            } label: {
                                ColdCard(gradient: [.frostGreen, .iceTeal]) {
                                    ColdHeader(
                                        title: e.productName,
                                        subtitle: e.meltSeverityLevel,
                                        icon: "drop.fill",
                                        gradient: [.frostGreen, .iceTeal]
                                    )
                                    
                                    ColdStatRow(items: [
                                        ("Qty", "\(e.quantityAffected)", .iceTeal),
                                        ("Resale", "₹\(Int(e.totalResaleRevenue))", .frostGreen),
                                        ("Loss", "₹\(Int(e.totalMarginLoss))", .alertRed)
                                    ])
                                    
                                    ColdDetailRow(
                                        icon: "tag.fill",
                                        label: "Original",
                                        value: "₹\(Int(e.originalUnitPrice))",
                                        color: .coldBlue
                                    )
                                    
                                    ColdDetailRow(
                                        icon: "arrow.down.right",
                                        label: "Resale",
                                        value: "₹\(Int(e.resaleUnitPrice))",
                                        color: .frostGreen
                                    )
                                    
                                    ColdFooter(
                                        text: e.approvedBy,
                                        gradient: [.frostGreen, .iceTeal]
                                    )
                                }
                                .contextMenu {
                                    deleteMenu(
                                        entry: e,
                                        entries: manager.entries,
                                        delete: manager.deleteItem
                                    )
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Partial Melt")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { showAdd = true } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundColor(.frostGreen)
                    }
                }
            }
            .sheet(isPresented: $showAdd) {
                AddEditPartialMeltResaleView(entryToEdit: nil)
                    .environmentObject(manager)
            }
        }
    }
}
