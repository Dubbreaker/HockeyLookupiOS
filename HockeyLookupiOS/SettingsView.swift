//
//  SettingsView.swift
//  HockeyLookup
//
//  Created by Joseph Pardo on 3/27/26.
//


import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var appState: AppState
    @AppStorage("userZipcode") private var zipcode: String = ""
    @FocusState private var isZipcodeFocused: Bool
    
    var body: some View {
        NavigationView {
            ZStack {
                // Gradient background
                LinearGradient(
                    colors: [Color.blue.opacity(0.1), Color.cyan.opacity(0.05)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        // Location settings card
                        VStack(alignment: .leading, spacing: 16) {
                            Label("Location", systemImage: "location.fill")
                                .font(.headline)
                                .foregroundStyle(.blue)
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Zipcode")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                
                                HStack {
                                    TextField("Enter zipcode", text: $zipcode)
                                        .keyboardType(.numberPad)
                                        .focused($isZipcodeFocused)
                                        .font(.title3)
                                        .fontWeight(.medium)
                                        .padding()
                                        .background(Color(.systemBackground).opacity(0.6), in: RoundedRectangle(cornerRadius: 12))
                                        .onChange(of: zipcode) { oldValue, newValue in
                                            // Limit to 5 digits
                                            if newValue.count > 5 {
                                                zipcode = String(newValue.prefix(5))
                                            }
                                            // Only allow numeric characters
                                            zipcode = zipcode.filter { $0.isNumber }
                                        }
                                    
                                    if zipcode.count == 5 {
                                        Image(systemName: "checkmark.circle.fill")
                                            .foregroundStyle(.green)
                                            .font(.title2)
                                    }
                                }
                                
                                if !zipcode.isEmpty && zipcode.count < 5 {
                                    HStack(spacing: 4) {
                                        Image(systemName: "exclamationmark.triangle.fill")
                                        Text("Zipcode must be 5 digits")
                                    }
                                    .font(.caption)
                                    .foregroundStyle(.red)
                                }
                                
                                Text("We'll use this to find ice rinks near you")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(20)
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20))
                        .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
                        .padding(.horizontal)
                        .padding(.top, 20)
                        
                        Spacer()
                    }
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button {
                        isZipcodeFocused = false
                    } label: {
                        Text("Done")
                            .fontWeight(.semibold)
                    }
                }
            }
        }
    }
}

#Preview("Settings") {
    SettingsView()
        .environmentObject(AppState())
}

