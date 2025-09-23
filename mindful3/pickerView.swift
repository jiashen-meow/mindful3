//
//  pickerView.swift
//  mindful3
//
//  Created by Jia Shen on 9/23/25.
//

import SwiftUI
import FamilyControls
import DeviceActivity

struct pickerView: View {
    @State private var friendSelection = FamilyActivitySelection()
    @State private var foulSelection = FamilyActivitySelection()
    @State private var showingFriendPicker = false
    @State private var showingFoulPicker = false
    @State private var context: DeviceActivityReport.Context = .totalActivity
    
    @State private var segmentInterval: DeviceActivityFilter.SegmentInterval = .daily(
        during: Calendar.current.dateInterval(of: .day, for: .now)!
    )
    
    private var friendFilter: DeviceActivityFilter {
        DeviceActivityFilter(
            segment: segmentInterval,
            applications: friendSelection.applicationTokens,
            categories: friendSelection.categoryTokens,
            webDomains: friendSelection.webDomainTokens
        )
    }
    
    private var foulFilter: DeviceActivityFilter {
        DeviceActivityFilter(
            segment: segmentInterval,
            applications: foulSelection.applicationTokens,
            categories: foulSelection.categoryTokens,
            webDomains: foulSelection.webDomainTokens
        )
    }
    
    var body: some View {
        VStack {
            if friendSelection.categoryTokens.isEmpty && friendSelection.applicationTokens.isEmpty {
                Button("pick your friend") {
                    showingFriendPicker = true
                }
                .padding(100)
            } else {
                ScrollView {
                    DeviceActivityReport(context, filter: friendFilter)
                        .frame(minHeight: 300)
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(8)
                        .onAppear {
                            print("DeviceActivityReport appeared")
                            print("Context: \(context)")
                            print("Filter segment: \(friendFilter.segmentInterval)")
                            print("Selected apps: \(friendSelection.applicationTokens)")
                            print("Selected categories: \(friendSelection.categoryTokens)")
                        }
                }
            }

            
            if foulSelection.categoryTokens.isEmpty && foulSelection.applicationTokens.isEmpty {
                Button("pick your foul") {
                    showingFoulPicker = true
                }
                .padding(100)
            } else {
                ScrollView {
                    DeviceActivityReport(context, filter: foulFilter)
                        .frame(minHeight: 300)
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(8)
                        .onAppear {
                            print("DeviceActivityReport appeared")
                            print("Context: \(context)")
                            print("Filter segment: \(foulFilter.segmentInterval)")
                            print("Selected apps: \(foulSelection.applicationTokens)")
                            print("Selected categories: \(foulSelection.categoryTokens)")
                        }
                }
            }
            HStack {
                Button("reselect") {
                    friendSelection = FamilyActivitySelection()
                    foulSelection = FamilyActivitySelection()
                }
                Button("start battle!") {
                    
                }
                .padding()
            }

        }
        .sheet(isPresented: $showingFriendPicker) {
            NavigationView {
                FamilyActivityPicker(selection: $friendSelection)
                    .navigationTitle("Select Apps & Categories")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarTrailing) {
                            Button("Done") {
                                showingFriendPicker = false
                            }
                        }
                    }
            }
        }
        .sheet(isPresented: $showingFoulPicker) {
            NavigationView {
                FamilyActivityPicker(selection: $foulSelection)
                    .navigationTitle("Select Apps & Categories")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarTrailing) {
                            Button("Done") {
                                showingFoulPicker = false
                            }
                        }
                    }
            }
        }
    }
}

#Preview {
    pickerView()
}
