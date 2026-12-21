//
//  MyApp.swift




import SwiftUI

@main
struct EP1Only: App {
    @State private var modelData = ModelData()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(modelData)
        }
    }
}
