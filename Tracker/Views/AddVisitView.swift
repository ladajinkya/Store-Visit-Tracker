//
//  AddVisitView.swift
//  Tracker
//
//  Created by Mac on 18/12/26.
//

import SwiftUI
import SwiftData

struct AddVisitView: View {

    @Environment(\.modelContext)
    private var modelContext

    @Environment(\.dismiss)
    private var dismiss

    @StateObject private var viewModel =
        AddVisitViewModel()

    var body: some View {

        NavigationStack {

            Form {

                Section("Shop Details") {

                    TextField(
                        "Enter shop name",
                        text: $viewModel.shopName
                    )
                    .textInputAutocapitalization(.words)
                }

                Section("Visit Outcome") {

                    Picker(
                        "Outcome",
                        selection: $viewModel.outcome
                    ) {

                        ForEach(
                            VisitOutcome.allCases
                        ) { outcome in

                            Text(outcome.rawValue)
                                .tag(outcome)
                        }
                    }
                }

                Section("Notes") {

                    TextField(
                        "Enter visit notes",
                        text: $viewModel.note,
                        axis: .vertical
                    )
                    .lineLimit(4...6)
                }

                if let error = viewModel.errorMessage {

                    Section {

                        Text(error)
                            .foregroundStyle(.red)
                    }
                }

                Section {

                    Button {

                        let saved = viewModel.saveVisit(
                            context: modelContext
                        )

                        if saved {
                            dismiss()
                        }

                    } label: {

                        Text("Save Visit")
                            .frame(maxWidth: .infinity)
                    }
                }
            }
            .navigationTitle("Add Visit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {

                ToolbarItem(
                    placement: .topBarLeading
                ) {

                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}
