import SwiftData
import SwiftUI

struct BottleListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \BourbonBottle.createdAt, order: .reverse) private var bottles: [BourbonBottle]

    @State private var searchText = ""
    @State private var isAddingBottle = false
    @State private var isScanningBarcode = false
    @State private var scannedBarcode = ""

    private var filteredBottles: [BourbonBottle] {
        bottles.filter { $0.matches(searchText) }
    }

    var body: some View {
        NavigationStack {
            Group {
                if bottles.isEmpty {
                    ContentUnavailableView(
                        "Hey, You Have No Bottles Yet",
                        systemImage: "shippingbox",
                        description: Text("Add a bottle manually or scan a barcode to start your collection.")
                    )
                } else if filteredBottles.isEmpty {
                    ContentUnavailableView.search(text: searchText)
                } else {
                    List {
                        ForEach(filteredBottles) { bottle in
                            NavigationLink {
                                BottleDetailView(bottle: bottle)
                            } label: {
                                BottleRow(bottle: bottle)
                            }
                        }
                        .onDelete(perform: deleteBottles)
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("VaultedBourbon")
            .searchable(text: $searchText, prompt: "Search brand, name, type, store")
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button {
                        isScanningBarcode = true
                    } label: {
                        Label("Scan Barcode", systemImage: "barcode.viewfinder")
                    }

                    Button {
                        scannedBarcode = ""
                        isAddingBottle = true
                    } label: {
                        Label("Add Bottle", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $isAddingBottle) {
                BottleEditorView(initialBarcode: scannedBarcode)
            }
            .sheet(isPresented: $isScanningBarcode) {
                BarcodeScannerView { code in
                    scannedBarcode = code
                    isScanningBarcode = false
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                        isAddingBottle = true
                    }
                }
            }
        }
    }

    private func deleteBottles(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(filteredBottles[index])
        }
    }
}

private struct BottleRow: View {
    let bottle: BourbonBottle

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline) {
                Text(bottle.displayTitle)
                    .font(.headline)
                    .lineLimit(2)

                Spacer()

                if bottle.hasPurchasePrice {
                    Text(bottle.purchasePriceText)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.secondary)
                }
            }

            if !bottle.subtitle.isEmpty {
                Text(bottle.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            if !bottle.barcode.isEmpty {
                Label(bottle.barcode, systemImage: "barcode")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    BottleListView()
        .modelContainer(for: BourbonBottle.self, inMemory: true)
}
