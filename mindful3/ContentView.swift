//
//  ContentView.swift
//  mindful3
//
//  Created by Jia Shen on 9/20/25.
//

import SwiftUI
import DeviceActivity
import FamilyControls
internal import ManagedSettings

extension DeviceActivityReport.Context {
    // If your app initializes a DeviceActivityReport with this context, then the system will use
    // your extension's corresponding DeviceActivityReportScene to render the contents of the
    // report.
    static let totalActivity = Self("Total Activity")
    static let friendAppActivity = Self("Friend App Activity")
    static let foulAppActivity = Self("Foul App Activity")
}

struct ContentView: View {
    @State private var selection = FamilyActivitySelection()
    @State private var context: DeviceActivityReport.Context = .totalActivity
    @State private var showingPicker = false
    @State private var authorizationStatus: AuthorizationStatus = .notDetermined
    @State private var segmentInterval: DeviceActivityFilter.SegmentInterval = .daily(
        during: Calendar.current.dateInterval(of: .day, for: .now)!
    )
    
    private var filter: DeviceActivityFilter {
        DeviceActivityFilter(
            segment: segmentInterval,
            applications: selection.applicationTokens,
            categories: selection.categoryTokens,
            webDomains: selection.webDomainTokens
        )
    }

    public var body: some View {
        VStack {
            //            // Button to show category picker
            //            Button("Select Apps & Categories") {
            //                showingPicker = true
            //            }
            //            .padding()
            //            .disabled(authorizationStatus != .approved)
            
            // Show authorization status
            if authorizationStatus == .denied {
                Text("Family Controls access denied. Please enable in Settings.")
                    .foregroundColor(.red)
                    .font(.caption)
            } else if authorizationStatus == .notDetermined {
                Text("Requesting Family Controls permission...")
                    .foregroundColor(.orange)
                    .font(.caption)
            }
            
            if authorizationStatus == .approved {
                pickerView()
            }

            
            //            // Show selected categories count
            //            if !selection.categoryTokens.isEmpty {
            //                Text("Selected Categories: \(selection.categoryTokens.count)")
            //                    .font(.caption)
            //                    .foregroundColor(.secondary)
            //            }
            //            
            //            if !selection.applicationTokens.isEmpty {
            //                Text("Selected Apps: \(selection.applicationTokens.count)")
            //                    .font(.caption)
            //                    .foregroundColor(.secondary)
            //            }
            
            //            // Only show report if authorized and have selection
            //            if authorizationStatus == .approved && (!selection.applicationTokens.isEmpty || !selection.categoryTokens.isEmpty) {
            //                VStack {
            //                    Text("Device Activity Report:")
            //                        .font(.headline)
            //                    
            //                    DeviceActivityReport(context, filter: filter)
            //                        .frame(minHeight: 200)
            //                        .background(Color.gray.opacity(0.1))
            //                        .cornerRadius(8)
            //                        .onAppear {
            //                            print("DeviceActivityReport appeared")
            //                            print("Context: \(context)")
            //                            print("Filter segment: \(filter.segmentInterval)")
            //                            print("Selected apps: \(selection.applicationTokens)")
            //                            print("Selected categories: \(selection.categoryTokens)")
            //                        }
            //                }
            //            } else if authorizationStatus == .approved {
            //                Text("Please select apps or categories to view report")
            //                    .foregroundColor(.secondary)
            //                    .padding()
            //            } else {
            //                Text("Family Controls authorization required")
            //                    .foregroundColor(.secondary)
            //                    .padding()
            //            }
            //            
            //                Spacer()
            //            }
            //            .padding()
//                        .onAppear {
//                            // Check current authorization status
//                            authorizationStatus = AuthorizationCenter.shared.authorizationStatus
//                            
//                            Task {
//                                if authorizationStatus == .notDetermined {
//                                    do {
//                                        try await AuthorizationCenter.shared.requestAuthorization(for: .individual)
//                                        print("Authorization granted")
//                                        authorizationStatus = AuthorizationCenter.shared.authorizationStatus
//                                    } catch {
//                                        print("Failed to enroll user with error: \(error)")
//                                        authorizationStatus = .denied
//                                    }
//                                }
//                            }
//                        }
            //            .sheet(isPresented: $showingPicker) {
            //                NavigationView {
            //                    FamilyActivityPicker(selection: $selection)
            //                        .navigationTitle("Select Apps & Categories")
            //                        .navigationBarTitleDisplayMode(.inline)
            //                        .toolbar {
            //                            ToolbarItem(placement: .navigationBarTrailing) {
            //                                Button("Done") {
            //                                    showingPicker = false
            //                                }
            //                            }
            //                        }
            //                }
            //            }
        }
        .onAppear {
            // Check current authorization status
            authorizationStatus = AuthorizationCenter.shared.authorizationStatus

            Task {
                if authorizationStatus == .notDetermined {
                    do {
                        try await AuthorizationCenter.shared.requestAuthorization(for: .individual)
                        print("Authorization granted")
                        authorizationStatus = AuthorizationCenter.shared.authorizationStatus
                    } catch {
                        print("Failed to enroll user with error: \(error)")
                        authorizationStatus = .denied
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
