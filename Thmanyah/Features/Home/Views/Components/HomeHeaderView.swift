//
//  HomeHeaderView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 10/12/2025.
//

import SwiftUI

struct HomeHeaderView: View {
    var onSearchTap: (() -> Void)? = nil
    var onProfileTap: (() -> Void)? = nil

    @State private var showSearch = false
    @State private var showGreeting = false
    @State private var showProfile = false

    private var greeting: LocalizedStringKey {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12:
            return L10n.Greeting.goodMorning
        case 12..<17:
            return L10n.Greeting.goodAfternoon
        case 17..<21:
            return L10n.Greeting.goodEvening
        default:
            return L10n.Greeting.hello
        }
    }

    var body: some View {
        HStack(spacing: 12) {
            // Profile Avatar (Far Right)
            Button(action: { onProfileTap?() }) {
                Circle()
                    .fill(Color.green)
                    .frame(width: 44, height: 44)
                    .overlay(
                        Image(systemName: AppIcons.profile)
                            .foregroundColor(.white)
                    )
            }
            .opacity(showProfile ? 1 : 0)
            .scaleEffect(showProfile ? 1 : 0.5)


            // Greeting + Icon
            HStack(spacing: 6) {
                Text(greeting)
                    .appFont(.headerSmall)
                    .foregroundColor(.white)

                Image(systemName: AppIcons.star)
                    .foregroundColor(.yellow)
                    .font(.body)
            }
            .opacity(showGreeting ? 1 : 0)
            .offset(x: showGreeting ? 0 : 30)
            Spacer()

            // Search Button (Left)
            Button(action: { onSearchTap?() }) {
                Image(systemName: AppIcons.search)
                    .font(.title2)
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
                    .background(Color.white.opacity(0.1))
                    .clipShape(Circle())
            }
            .accessibilityIdentifier(AccessibilityIdentifiers.Home.searchButton)
            .opacity(showSearch ? 1 : 0)
            .offset(x: showSearch ? 0 : -30)



        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .background(Color.black)
        .onAppear {
            animateHeader()
        }
    }

    private func animateHeader() {
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7).delay(0.0)) {
            showSearch = true
        }
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7).delay(0.1)) {
            showProfile = true
        }
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7).delay(0.2)) {
            showGreeting = true
        }
    }
}

#Preview {
    HomeHeaderView()
        .background(Color.black)
}
