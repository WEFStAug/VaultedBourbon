import SwiftUI

struct BottleDetailView: View {
    let bottle: BourbonBottle
    @State private var isEditing = false

    var body: some View {
        List {
            Section {
                LabeledContent("Brand", value: bottle.brand.isEmpty ? "Not entered" : bottle.brand)
                LabeledContent("Type", value: bottle.type.isEmpty ? "Not entered" : bottle.type)
                LabeledContent("Name", value: bottle.name.isEmpty ? "Not entered" : bottle.name)
            }

            Section("Purchase") {
                LabeledContent("Price", value: bottle.purchasePriceText)
                LabeledContent("Purchased From", value: bottle.purchasedFrom.isEmpty ? "Not entered" : bottle.purchasedFrom)
            }

            Section("Barcode") {
                LabeledContent("Code", value: bottle.barcode.isEmpty ? "Not entered" : bottle.barcode)
            }

            if !bottle.notes.isEmpty {
                Section("Notes") {
                    Text(bottle.notes)
                }
            }
        }
        .navigationTitle(bottle.displayTitle)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            Button {
                isEditing = true
            } label: {
                Label("Edit", systemImage: "pencil")
            }
        }
        .sheet(isPresented: $isEditing) {
            BottleEditorView(bottle: bottle)
        }
    }
}
