import SwiftData
import SwiftUI

struct BottleEditorView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    private let bottle: BourbonBottle?

    @State private var brand: String
    @State private var type: String
    @State private var name: String
    @State private var price: String
    @State private var purchasedFrom: String
    @State private var barcode: String
    @State private var notes: String
    @State private var isScanningBarcode = false
    @State private var showInvalidPrice = false

    init(bottle: BourbonBottle? = nil, initialBarcode: String = "") {
        self.bottle = bottle
        _brand = State(initialValue: bottle?.brand ?? "")
        _type = State(initialValue: bottle?.type ?? "")
        _name = State(initialValue: bottle?.name ?? "")
        _price = State(initialValue: bottle?.hasPurchasePrice == true ? String(format: "%.2f", bottle?.purchasePrice ?? 0) : "")
        _purchasedFrom = State(initialValue: bottle?.purchasedFrom ?? "")
        _barcode = State(initialValue: bottle?.barcode ?? initialBarcode)
        _notes = State(initialValue: bottle?.notes ?? "")
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Bottle") {
                    TextField("Brand", text: $brand)
                        .textContentType(.organizationName)
                    TextField("Type", text: $type)
                    TextField("Name", text: $name)
                }

                Section("Purchase") {
                    TextField("Purchase Price", text: $price)
                        .keyboardType(.decimalPad)
                    TextField("Where Purchased", text: $purchasedFrom)
                        .textContentType(.organizationName)
                }

                Section("Barcode") {
                    HStack {
                        TextField("Barcode", text: $barcode)
                            .keyboardType(.numbersAndPunctuation)

                        Button {
                            isScanningBarcode = true
                        } label: {
                            Label("Scan", systemImage: "barcode.viewfinder")
                                .labelStyle(.iconOnly)
                        }
                        .buttonStyle(.borderless)
                    }
                }

                Section("Notes") {
                    TextField("Notes", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle(bottle == nil ? "Add Bottle" : "Edit Bottle")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveBottle()
                    }
                    .fontWeight(.semibold)
                }
            }
            .alert("Check Purchase Price", isPresented: $showInvalidPrice) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("Enter a valid number, or leave purchase price blank.")
            }
            .sheet(isPresented: $isScanningBarcode) {
                BarcodeScannerView { code in
                    barcode = code
                    isScanningBarcode = false
                }
            }
        }
    }

    private func saveBottle() {
        let trimmedPrice = price.trimmingCharacters(in: .whitespacesAndNewlines)
        let parsedPrice: Double
        let hasPrice: Bool

        if trimmedPrice.isEmpty {
            parsedPrice = 0
            hasPrice = false
        } else if let value = Double(trimmedPrice), value >= 0 {
            parsedPrice = value
            hasPrice = true
        } else {
            showInvalidPrice = true
            return
        }

        let targetBottle = bottle ?? BourbonBottle()
        targetBottle.brand = brand.trimmingCharacters(in: .whitespacesAndNewlines)
        targetBottle.type = type.trimmingCharacters(in: .whitespacesAndNewlines)
        targetBottle.name = name.trimmingCharacters(in: .whitespacesAndNewlines)
        targetBottle.purchasePrice = parsedPrice
        targetBottle.hasPurchasePrice = hasPrice
        targetBottle.purchasedFrom = purchasedFrom.trimmingCharacters(in: .whitespacesAndNewlines)
        targetBottle.barcode = barcode.trimmingCharacters(in: .whitespacesAndNewlines)
        targetBottle.notes = notes.trimmingCharacters(in: .whitespacesAndNewlines)
        targetBottle.updatedAt = Date()

        if bottle == nil {
            modelContext.insert(targetBottle)
        }

        dismiss()
    }
}

#Preview {
    BottleEditorView()
        .modelContainer(for: BourbonBottle.self, inMemory: true)
}
