//
//  MyApp.swift




import SwiftUI

@main
struct EP328: App {
    @State private var modelData = ModelData()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(modelData)
        }
    }
}
