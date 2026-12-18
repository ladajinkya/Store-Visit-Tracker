//
//  VisitListView.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import SwiftUI
import SwiftData

import SwiftUI
import SwiftData

struct VisitListView: View {
    @StateObject private var networkMonitor =
        NetworkMonitor()
    @Environment(\.modelContext)
    private var modelContext

    @Environment(\.scenePhase)
    private var scenePhase

    @StateObject private var viewModel =
        VisitListViewModel()

    @State private var showAddVisit = false

    var body: some View {

        NavigationStack {

            Group {

                if viewModel.visits.isEmpty {
                    ContentUnavailableView(
                        "NO Data",
                        systemImage: "storefront",
                        description: Text("Tap + to record your first show visit.")
                    )
                } else {

                    List(viewModel.visits) { visit in

                        VisitRowView(
                            visit: visit,
                            onRetry: {

                                Task {
                                    await viewModel.retryVisit(
                                        id: visit.id
                                    )
                                }
                            }
                        )
                    }
                    .refreshable {

                        await viewModel.synchronize()
                    }
                }
            }
            .navigationTitle("Today's Visits")
            .toolbar {

                ToolbarItem(
                    placement: .topBarTrailing
                ) {

                    Button {

                        showAddVisit = true

                    } label: {

                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(
                isPresented: $showAddVisit,
                onDismiss: {

                    viewModel.refresh()

                    Task {
                        await viewModel.synchronize()
                    }
                }
            ) {

                AddVisitView()
            }
            .onAppear {

                viewModel.configure(
                    context: modelContext
                )

                viewModel.refresh()

                Task {
                    await viewModel.synchronize()
                }
            }
            .onChange(of: networkMonitor.isConnected) { _, connected in

                if connected {

                    Task {
                        await viewModel.synchronize()
                    }
                }
            }
        }
    }
}
