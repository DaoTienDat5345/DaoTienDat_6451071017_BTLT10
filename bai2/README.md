# Bai 2 - Product Detail (GET + JSON Parsing)

Ung dung hien thi chi tiet 1 san pham tu API bang `FutureBuilder`.

## Da lam theo yeu cau

- Goi API GET tra ve 1 object JSON (`https://fakestoreapi.com/products/1`)
- Parse JSON thanh `ProductModel.fromJson()`
- Hien thi `title`, `price`, `description` (co them hinh anh neu co)
- Co loading state (`CircularProgressIndicator`)
- Co error handling + nut `Try again`

## Cau truc chinh

- `lib/data/models/product_model.dart`
- `lib/data/services/product_api_service.dart`
- `lib/data/repository/product_repository.dart`
- `lib/controllers/product_controller.dart`
- `lib/screens/products/product_detail_screen.dart`
- `lib/app/routes.dart`, `lib/app/app.dart`

## Chay nhanh

```bash
flutter pub get
flutter run
```

Mac dinh app mo route `'/product-detail'`.
