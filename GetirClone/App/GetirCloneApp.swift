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
    @State private var orders = OrderStore()
    
    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(cart)
                .environment(orders)
        }
    }
}
