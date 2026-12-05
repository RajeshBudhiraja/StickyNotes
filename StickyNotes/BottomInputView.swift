//
//  BottomInputView.swift
//  StickyNotes
//
//  Created by Rajesh Budhiraja on 05/12/26.
//

import SwiftUI

struct BottomInputView: View {
    var onMicTap: () -> Void = {}
    var onPasteTap: () -> Void = {}
    var onNewNoteTap: () -> Void = {}

    var body: some View {
        GlassEffectContainer(spacing: 12) {
            HStack {
                HStack(spacing: 4) {
                    Button(action: onMicTap) {
                        Image(systemName: "mic.fill")
                            .font(.system(size: 17, weight: .semibold))
                            .frame(width: 44, height: 44)
                            .contentShape(Circle())
                    }
                    .accessibilityLabel("Voice Sticky")

                    Button(action: onPasteTap) {
                        Image(systemName: "doc.on.clipboard")
                            .font(.system(size: 17, weight: .semibold))
                            .frame(width: 44, height: 44)
                            .contentShape(Circle())
                    }
                    .accessibilityLabel("Paste Sticky")
                }
                .foregroundStyle(.primary)
                .padding(.horizontal, 6)
                .glassEffect(.regular.interactive(), in: .capsule)

                Spacer()

                // Primary circular + FAB
                Button(action: onNewNoteTap) {
                    Image(systemName: "plus")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundStyle(.black)
                        .frame(width: 34, height: 34)
                }
                .buttonStyle(.glassProminent)
                .buttonBorderShape(.circle)
                .tint(Color(red: 0.98, green: 0.80, blue: 0.14))
                .accessibilityLabel("New Sticky Note")
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 6)
    }
}

#Preview {
    ZStack(alignment: .bottom) {
        Image(.wallBrick)
            .resizable()
            .ignoresSafeArea()
        BottomInputView()
    }
}
