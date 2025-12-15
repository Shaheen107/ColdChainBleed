import SwiftUI

struct ContentView: View {
    
    // MARK: - Managers
    @StateObject private var powerCutManager = PowerCutLossManager()
    @StateObject private var freezerManager = FreezerInefficiencyManager()
    @StateObject private var abuseManager = TemperatureAbuseLossManager()
    @StateObject private var meltManager = PartialMeltResaleManager()
    
    var body: some View {
        TabView {
            
            // 1️⃣ Power Cut Loss
            PowerCutLossListView()
                .environmentObject(powerCutManager)
                .tabItem {
                    Label("Power Cut", systemImage: "bolt.fill")
                }
            
            // 2️⃣ Freezer Inefficiency
            FreezerInefficiencyListView()
                .environmentObject(freezerManager)
                .tabItem {
                    Label("Freezer", systemImage: "snowflake")
                }
            
            // 3️⃣ Temperature Abuse
            TemperatureAbuseLossListView()
                .environmentObject(abuseManager)
                .tabItem {
                    Label("Temp Abuse", systemImage: "thermometer.sun.fill")
                }
            
            // 4️⃣ Partial Melt
            PartialMeltResaleListView()
                .environmentObject(meltManager)
                .tabItem {
                    Label("Partial Melt", systemImage: "drop.fill")
                }
        }
        .preferredColorScheme(.dark)
    }
}
