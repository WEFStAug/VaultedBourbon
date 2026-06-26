import Foundation
import SwiftData

@Model
final class BourbonBottle {
    var brand: String = ""
    var type: String = ""
    var name: String = ""
    var purchasePrice: Double = 0
    var hasPurchasePrice: Bool = false
    var purchasedFrom: String = ""
    var barcode: String = ""
    var notes: String = ""
    var createdAt: Date = Date()
    var updatedAt: Date = Date()

    init(
        brand: String = "",
        type: String = "",
        name: String = "",
        purchasePrice: Double = 0,
        hasPurchasePrice: Bool = false,
        purchasedFrom: String = "",
        barcode: String = "",
        notes: String = ""
    ) {
        self.brand = brand
        self.type = type
        self.name = name
        self.purchasePrice = purchasePrice
        self.hasPurchasePrice = hasPurchasePrice
        self.purchasedFrom = purchasedFrom
        self.barcode = barcode
        self.notes = notes
        self.createdAt = Date()
        self.updatedAt = Date()
    }

    var displayTitle: String {
        let pieces = [brand, name].filter { !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
        return pieces.isEmpty ? "Untitled Bottle" : pieces.joined(separator: " ")
    }

    var subtitle: String {
        let pieces = [type, purchasedFrom].filter { !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
        return pieces.joined(separator: " • ")
    }

    var purchasePriceText: String {
        guard hasPurchasePrice else { return "Not entered" }
        return purchasePrice.formatted(.currency(code: Locale.current.currency?.identifier ?? "USD"))
    }

    func matches(_ searchText: String) -> Bool {
        let trimmedSearch = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedSearch.isEmpty else { return true }

        return [
            brand,
            type,
            name,
            purchasedFrom,
            barcode,
            notes,
            purchasePriceText
        ].contains { value in
            value.localizedCaseInsensitiveContains(trimmedSearch)
        }
    }
}
