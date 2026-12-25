//
//  SortColumnTitleView.swift
//  Crypto
//

import SwiftUI

struct SortColumnTitleView<Option: Hashable>: View {
    let title: String
    let sortOption: Option
    @Binding var selectedOption: Option
    @Binding var order: SortOrder
    
    var body: some View {
        HStack(spacing: 4) {
            Text(title)
            Image(systemName: "chevron.down")
                .opacity(selectedOption == sortOption ? 1 :  0)
                .rotationEffect(.degrees(order == .forward ? 0 : 180))
        }
        .onTapGesture {
            if selectedOption == sortOption {
                order = order == .forward ? .reverse : .forward
            } else {
                selectedOption = sortOption
            }
        }
    }
}
