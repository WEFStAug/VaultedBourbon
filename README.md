# VaultedBourbon

VaultedBourbon is a native iPhone app for keeping a searchable bourbon collection. It supports manual bottle entry, barcode scanning with the iPhone camera, and iCloud syncing through SwiftData and CloudKit.

## Features

- Add bourbon bottles with brand, type, name, purchase price, purchased-from location, barcode, and notes.
- Scan EAN, UPC, Code 39, Code 93, Code 128, PDF417, and QR barcodes.
- Search across brand, type, name, store, barcode, notes, and price.
- View, edit, and delete bottles.
- Store data locally with SwiftData.
- Sync data privately through iCloud after you configure your Apple Developer team and CloudKit container.

## Requirements

- A Mac with Xcode 15 or newer.
- iOS 17 or newer on the target iPhone.
- An Apple ID signed into Xcode.
- An Apple Developer Program membership is recommended for reliable iCloud/CloudKit testing on your own devices.

## Build And Install

1. Open `VaultedBourbon.xcodeproj` in Xcode.
2. Select the `VaultedBourbon` project in the left navigator.
3. Select the `VaultedBourbon` target.
4. Open the `Signing & Capabilities` tab.
5. Choose your Apple Developer Team.
6. Change the Bundle Identifier from `com.example.VaultedBourbon` to something unique, such as `com.yourname.VaultedBourbon`.
7. Add the `iCloud` capability if Xcode does not already show it.
8. Under iCloud, enable `CloudKit`.
9. Create or select an iCloud container. A common format is `iCloud.com.yourname.VaultedBourbon`.
10. Open `VaultedBourbon/VaultedBourbon.entitlements` and replace `iCloud.com.example.VaultedBourbon` with the same iCloud container identifier.
11. Open `VaultedBourbon/VaultedBourbonApp.swift` and replace `iCloud.com.example.VaultedBourbon` in the `ModelConfiguration` with the same iCloud container identifier.
12. Connect your iPhone with a USB cable, or select it through Xcode's wireless device list.
13. On the iPhone, trust the Mac if prompted.
14. In Xcode's toolbar, choose your iPhone as the run destination.
15. Press `Cmd+R` or click the Run button.
16. If iOS asks for camera permission, allow it so barcode scanning works.

## First Run

1. Tap the `+` button to manually add a bottle.
2. Tap the barcode button to scan a barcode and start a new bottle record with the code filled in.
3. Use the search field at the top of the list to filter the collection.
4. Tap any bottle to view details, then tap Edit to update it.
5. Swipe left on a bottle in the list to delete it.

## iCloud Notes

The app uses a private CloudKit database, so collection data is tied to your iCloud account and is not public. iCloud syncing requires the same CloudKit container identifier in three places:

- Xcode `Signing & Capabilities`
- `VaultedBourbon/VaultedBourbon.entitlements`
- `VaultedBourbon/VaultedBourbonApp.swift`

For production distribution through TestFlight or the App Store, configure the CloudKit container in the Apple Developer portal and deploy the CloudKit schema from Xcode after you have tested the app.

## Project Structure

- `VaultedBourbonApp.swift`: App entry point and SwiftData/CloudKit container setup.
- `BourbonBottle.swift`: SwiftData model for each bottle.
- `BottleListView.swift`: Main searchable collection list.
- `BottleEditorView.swift`: Add and edit form.
- `BottleDetailView.swift`: Bottle detail screen.
- `BarcodeScannerView.swift`: Camera barcode scanner.
- `Info.plist`: Camera permission description and app metadata.
- `VaultedBourbon.entitlements`: iCloud/CloudKit entitlement template.

## Troubleshooting

- If signing fails, make sure the Bundle Identifier is unique and your Apple Developer Team is selected.
- If iCloud sync does not work, verify that the same iCloud container identifier appears in Xcode capabilities, the entitlements file, and `VaultedBourbonApp.swift`.
- If barcode scanning shows a camera permission message, open iPhone Settings, find VaultedBourbon, and enable Camera.
- If the app installs but data does not appear on another device, confirm both devices are signed into the same iCloud account and have iCloud Drive enabled.
