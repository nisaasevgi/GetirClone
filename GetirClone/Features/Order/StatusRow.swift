//
//  StatusRow.swift
//  GetirClone
//
//  Created by Nisa on 24.12.2026.
//

import SwiftUI

struct StatusRow: View {
    let step: OrderStatus
    let current: OrderStatus

    private var isReached: Bool {
        step.rawValue <= current.rawValue
    }
    private var isCurrent: Bool {
        step == current
    }
    private var isLast: Bool {
        step.next == nil
    }
    private var isLineFilled: Bool {
        step.rawValue < current.rawValue
    }
    
    var body: some View {
        HStack(alignment: .top, spacing: 16){
            
            VStack(spacing: 0){
                Image(systemName: step.icon)
                    .font(.headline)
                    .foregroundStyle(isReached ? Color.white : Color.secondary)
                    .frame(width: 44, height: 44)
                    .background(isReached ? Color.brandPurple : Color.secondary.opacity(0.2))
                    .clipShape(Circle())
                
                if !isLast {
                    Rectangle()
                        .fill(isLineFilled ? Color.brandPurple : Color.secondary.opacity(0.3))
                        .frame(width: 3, height: 40)
                }
            }
            VStack(alignment: .leading, spacing: 4){
                Text(step.title)
                    .font(isCurrent ? .headline : .body)
                    .foregroundColor(isReached ? Color.primary : Color.secondary)
                
                if isCurrent{
                    Text("Şuan")
                        .font(.caption)
                        .foregroundStyle(Color.brandPurple)
                }
            }
            .padding(.top, 10)
        }
        
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 0) {
        StatusRow(step: .preparing, current: .onTheWay)
        StatusRow(step: .onTheWay, current: .onTheWay)
        StatusRow(step: .delivered, current: .onTheWay)
    }
    .padding()
}
