//
//  GetirCloneApp.swift
//  GetirClone
//
//  Created by Nisa on 16.12.2026.
//

import SwiftUI

@main
struct GetirCloneApp: App {
    @State private var cart = CartStore()
    
    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(cart)
        }
    }
}
