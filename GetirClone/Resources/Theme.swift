//
//  Theme.swift
//  GetirClone
//
//  Created by Nisa on 18.12.2026.
//

import Foundation
import SwiftUI

extension Color { // ek renkler
    static let brandPurple = Color(red: 0.36, green: 0.24, blue: 0.74)
    static let brandYellow = Color(red: 1.0, green: 0.83, blue: 0.0)
    static let cardBackground = Color(.systemGray6)
}
extension View { //mor üst bant
    func brandNavigationBar() -> some View {
        self
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color.brandPurple, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
    }
}
