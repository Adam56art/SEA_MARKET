# SEA MARKET — Flutter MVP starter

This is a **front-end prototype** for the SEA MARKET marine-equipment marketplace.

## Included in this prototype
- Arabic-first marketplace home screen
- Search by product title/category/city
- Category chips
- Demo product cards and product details
- Favorites (in-memory only)
- Add-listing form (in-memory only)
- Profile placeholder
- Surf-inspired colors and layout

## Important limitations
This is not yet a production marketplace:
- Login by phone and Google is not connected.
- Products are demo/in-memory data and disappear when the app restarts.
- Image upload, WhatsApp deep links, phone calls, moderation, and Firestore are not connected.
- French and English screens are planned but not yet translated.
- The sample product names/prices are fictional demo content.

## Run
1. Install Flutter SDK and Android Studio on a computer.
2. Create a Flutter project or use this folder.
3. Run `flutter pub get`.
4. Run `flutter run`.

## Next implementation phase
1. Create a Firebase project.
2. Add Android app and Firebase configuration (`google-services.json`).
3. Add Firebase Authentication (phone + Google).
4. Add Cloud Firestore and Firebase Storage.
5. Add verified seller contact fields and WhatsApp/phone actions.
6. Add listing image upload, reporting, moderation, and sold status.
7. Add proper Arabic/French/English localization and RTL/LTR switching.

## Suggested Firestore structure

### users/{uid}
- displayName: string
- email: string?
- phoneNumber: string?
- accountType: `individual` | `shop`
- city: string
- photoUrl: string?
- createdAt: timestamp
- isVerified: boolean

### products/{productId}
- sellerId: string
- title: map `{ ar, fr, en }`
- description: map `{ ar, fr, en }`
- categoryId: string
- condition: `new` | `used` | `used_good`
- priceMad: number
- cityId: string
- imageUrls: array<string>
- status: `active` | `sold` | `paused` | `removed`
- createdAt: timestamp
- updatedAt: timestamp
- soldAt: timestamp?

### users/{uid}/favorites/{productId}
- productId: string
- createdAt: timestamp

### reports/{reportId}
- reporterId: string
- targetType: `product` | `user`
- targetId: string
- reason: string
- details: string?
- status: `open` | `reviewing` | `resolved`
- createdAt: timestamp

## Business rules
- Only authenticated users can create listings.
- A user can edit/delete only their own listings.
- A listing marked `sold` is hidden from active search but retained as sold history.
- A listing remains active until the seller marks it sold, pauses it, or removes it.
- Contact information should be protected and shown only through deliberate contact actions.
- Never trust client-side price, seller identity, or status changes; enforce permissions in Firestore rules and server-side validation.
