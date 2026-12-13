# ShopLite — Мобайл апп хөгжүүлэлт (Flutter)

**Нэр:** Ч.Баасанбат  
**Оюутны код:** 23B1NUM0133

Энэ репозиторид 6 долоо хоногийн турш бүх лабораторийн кодоо хадгална.

```
├── README.md          ← энэ файл (доорх хэсгүүдийг бөглөнө)
├── screenshots/       ← дэлгэцийн зураг
├── lab1_dart/         ← Лаборатори 1: Dart дасгал
└── shoplite/          ← Лаборатори 1-д `flutter create`-оор үүсгэнэ
```

## Код хадгалах (лаборатори бүрийн төгсгөлд)

```bash
git add .
git commit -m "Lab 1: Dart модель, shoplite апп"
git push
git tag v0.1            # Лаб 1 → v0.1, Лаб 2 → v0.2, ...
git push origin v0.1
```

Push хийсний дараа GitHub дээрх **Actions** табаас автомат тестийн үр дүнг (ногоон ✓ / улаан ✗) харна.
`lab1_dart/test/` болон `.github/` хавтасны файлуудыг **өөрчлөхгүй**.

---

## Лаборатори 1

![flutter doctor](screenshots/flutter_doctor.png)
![shoplite](screenshots/shoplite.png)

### lab1_dart

- `dart test test/lab1_test.dart`: 25 / 25
- Бонус B1 (`dart test test/bonus_test.dart`): хийсэн
- Бонус B2 (AppBar дээрх сагсны Badge): хийсэн

### D2. Төслийн бүтэц

1. `lib/main.dart`-д ямар классууд байна? Аль нь StatelessWidget, аль нь StatefulWidget вэ?
   > `flutter create`-ийн үүсгэсэн анхны кодод `MyApp` (StatelessWidget), `MyHomePage` (StatefulWidget), түүний төлөвийг хадгалдаг `_MyHomePageState` (State) гэсэн 3 класс байсан. Би тэдгээрийг `ShopLiteApp` (StatelessWidget), `CartPage` (StatefulWidget), `_CartPageState` (State) болгож нэрлэсэн. `_count` хувьсагч `_CartPageState` дотор хадгалагдаж, `setState()` дуудахад дэлгэц дахин зурагдана.
2. `pubspec.yaml`-д ямар сангууд байна?
   > `dependencies`: `flutter` (Flutter SDK), `cupertino_icons` (iOS загварын дүрс). `dev_dependencies`: `flutter_test` (widget тест бичих), `flutter_lints` (кодын хэв маягийн шалгалт). Мөн `environment: sdk` хэсэгт Dart-ийн хувилбар заагдсан.
3. `android/` хавтас юунд хэрэгтэй вэ? Та ихэвчлэн аль хавтсанд код бичих вэ?
   > `android/` нь Android-д зориулсан native төсөл: Gradle тохиргоо, `AndroidManifest.xml` (аппын нэр, зөвшөөрөл), `MainActivity`, дүрс зэрэг байна. Flutter APK бүтээхдээ үүнийг ашигладаг. Хаа нэгтээ native тохиргоо (зөвшөөрөл, applicationId, minSdk) өөрчлөх үед л засна. Би кодоо ихэвчлэн `lib/` хавтсанд, тестээ `test/` хавтсанд бичнэ.

### D4. Hot reload ба hot restart

Туршихын өмнө тоолуурыг 3 болгосон.

| Өөрчлөлт | Hot reload (r) | Hot restart (R) |
|---|---|---|
| AppBar-ийн гарчгийг өөрчлөх | Гарчиг шууд солигдсон, тоолуур 3 хэвээр | Гарчиг солигдсон, тоолуур 0 болсон |
| seed өнгийг солих | Өнгө солигдсон, тоолуур 3 хэвээр | Өнгө солигдсон, тоолуур 0 болсон |
| `int _count = 0;` → `= 5` | Юу ч өөрчлөгдөөгүй, тоолуур 3 хэвээр | Тоолуур 5-аас эхэлсэн |
| `main()` дотор `print('start');` нэмэх | Терминалд юу ч хэвлэгдээгүй | Терминалд `start` хэвлэгдэж, тоолуур 0 болсон |

**Дүгнэлт:** аль тохиолдолд тоолуурын утга (state) хадгалагдсан бэ? Яагаад?
> Hot reload-ийн бүх тохиолдолд state (3) хадгалагдсан. Hot reload нь өөрчлөгдсөн кодыг ажиллаж буй Dart VM-д оруулаад `build()` методуудыг дахин дууддаг, харин байгаа `State` объектуудыг устгадаггүй. Тиймээс `_count`-ийн анхны утгыг өөрчлөх (field initializer) болон `main()`-ийг өөрчлөх нь reload-оор нөлөөлдөггүй: тэдгээр нь зөвхөн апп эхлэх үед нэг удаа ажилладаг. Hot restart нь аппыг `main()`-аас эхлүүлж, бүх state-ийг устгаад шинээр үүсгэдэг тул тоолуур анхны утгаараа (0 эсвэл 5) эхэлж, `print('start')` ажилласан.

---

## Лаборатори 2

![каталог](screenshots/lab2_catalog.png)
![өргөн дэлгэц](screenshots/lab2_wide.png)
![харанхуй горим](screenshots/lab2_dark.png)

- `flutter test test/lab2_test.dart`: 25 / 25
- Бонус: хийсэн (2 — каталогийн AppBar дээр PopupMenuButton-оор үнэ өсөх / буурах, үнэлгээгээр эрэмбэлэх)

### D6. Туршилт

1. **IndexedStack:** Каталогт хайлт бичээд өөр таб руу шилжээд буцахад юу болсон бэ? `body: [ … ][_index]` болгоход юу өөрчлөгдсөн бэ? Яагаад?
   > `IndexedStack`-тэй үед хайлтын текст болон шүүлтийн үр дүн хэвээр хадгалагдсан. `[ … ][_index]` болгоход өөр таб руу шилжээд буцахад хайлт хоосорч, бүх бараа дахин харагдсан. `IndexedStack` нь 4 дэлгэцийг бүгдийг нь модонд байлгаад зөвхөн нэгийг нь харуулдаг тул `_CatalogScreenState` устдаггүй. Харин `[ … ][_index]` нь зөвхөн сонгосон нэг дэлгэцийг модонд оруулдаг тул таб солиход каталог модноос гарч, State нь устаад буцаж ирэхэд шинээр (`_query = ''`) үүсдэг.
2. **Unbounded:** `GridView`-ийн гаднах `Expanded`-ийг авахад гарсан алдааны эхний мөр. Яагаад ийм алдаа гарав?
   > `Vertical viewport was given unbounded height.` Column нь хүүхдүүддээ босоо чиглэлд хязгааргүй (unbounded) өндөр өгдөг. GridView нь гүйлгэдэг (scroll) виджет тул өөрөө аль болох их зай эзлэхийг хүсдэг, хязгааргүй өндөр дотор хэмжээгээ тодорхойлж чадахгүй тул алдаа гарна. `Expanded` нь "Column-д үлдсэн зайг бүгдийг нь ав" гэж тодорхой өндөр өгдөг тул алдаа арилна.
3. **childAspectRatio:** 0.62 → 1.0 болгоход картад юу болсон бэ?
   > `childAspectRatio` = өргөн / өндөр. 0.62 үед карт өндөр (босоо тэгш өнцөгт), 1.0 үед карт дөрвөлжин болж намссан. Доод хэсэг (нэр, од, үнэ) өндрөө хадгалдаг тул зургийн хэсэг (`Expanded`) багасч, зураг жижгэрсэн.

### Асуулт

1. Таны бичсэн виджетүүдээс аль нь StatelessWidget, аль нь StatefulWidget вэ? Яагаад?
   > StatelessWidget: `RatingStars`, `PriceTag`, `ProductCard`, `ProfileScreen`, `HomeScreen`, `CartScreen`. Эдгээр нь зөвхөн гаднаас ирсэн утгыг (product, rating, darkMode) харуулдаг, өөрсдөө өөрчлөгддөг өгөгдөл хадгалдаггүй. StatefulWidget: `CatalogScreen` (`_query`, `_category`, `_sort` хэрэглэгч бичих, дарахад өөрчлөгдөнө), `HomeShell` (сонгосон таб `_index`), `ShopLiteApp` (`_themeMode`). Эдгээрт утга өөрчлөгдөхөд `setState()` дуудаж дэлгэцийг дахин зурдаг.
2. Харанхуй горимын төлөв аль виджетэд хадгалагдаж, `ProfileScreen` хүртэл яаж дамжиж байна вэ? Энэ аргын сул тал юу вэ?
   > Төлөв `ShopLiteApp`-ийн `_ShopLiteAppState` дотор `_themeMode` хувьсагчид хадгалагдана (lifting state up). `ShopLiteApp` → `HomeShell` → `ProfileScreen` гэж `darkMode` утга болон `onDarkModeChanged` callback-ийг constructor-ийн параметрээр дамжуулдаг. Switch дарахад callback дуудагдаж, `ShopLiteApp` дотор `setState` хийгдээд `MaterialApp`-ийн `themeMode` солигдоно. Сул тал: дунд байгаа `HomeShell` өөрөө ашигладаггүй утгыг зөвхөн дамжуулахын тулд авах ёстой болдог (prop drilling). Мод гүн болох тусам параметр олширч, засвар хийхэд хүндрэлтэй болно. Үүнийг 3-р лабд Provider-оор шийднэ.

---

## Лаборатори 3

![detail](screenshots/detail.png)
![cart](screenshots/cart.png)

- `flutter test test/lab3_test.dart`: 25 / 25
- `flutter test test/lab2_test.dart`: 25 / 25
- Бонус: B1 (сагс хоослох dialog) хийсэн · B2 (Буцаах) хийсэн

### Асуултууд

1. Таны кодонд `context.push` ба `context.go` хаана байна? Яагаад тэр газар нь тэрийг сонгосон бэ?
   > `context.push`: `catalog_screen.dart:38` (каталог → `/product/:id`), `home_screen.dart:64` (нүүрний карт → дэлгэрэнгүй), `favorites_screen.dart:40` (дуртай → дэлгэрэнгүй), `profile_screen.dart:31` (профайл → `/favorites`). Эдгээр нь бүгд "үзээд буцах" дэлгэц тул `push` ашигласан: шинэ дэлгэц стекийн дээр нэмэгдэж, back дарахад өмнөх дэлгэц (хайлт, scroll-той нь) хэвээр гарч ирнэ. `go`-тэй адил ажилладаг газар нь табууд: `home_shell.dart:24`-ийн `navigationShell.goBranch(i)` нь стекийг нэмэхгүйгээр байршлыг шууд `/catalog`, `/cart` гэх мэтээр солино — таб солиход back-аар өмнөх таб руу буцах шаардлагагүй. Лаб 4-т нэвтэрсний дараа `context.go('/')` ашиглана, учир нь нэвтрэх дэлгэц рүү back-аар буцах ёсгүй (стекийг бүхэлд нь солино).
2. `MultiProvider`-ийг яагаад `MaterialApp.router`-оос дээр байрлуулсан бэ?
   > Provider нь зөвхөн өөрөөсөө **доош** байгаа виджетүүдэд л харагддаг. `MaterialApp.router` дотор router-ийн бүх дэлгэц (табууд, `/product/:id`, `/favorites`) үүсдэг тул provider-ууд бүгдээс дээр байх ёстой. Ингэснээр аль ч дэлгэц `context.watch<CartProvider>()` хийхэд нэг л сагсыг олно. Хэрэв доор нь (жишээ нь нэг дэлгэц дотор) байвал бусад дэлгэц `ProviderNotFoundException` ("Could not find the correct Provider") алдаа өгнө, эсвэл дэлгэц бүр өөр өөр сагстай болно. Мөн `Consumer<SettingsProvider>` нь `MaterialApp.router`-ийн `themeMode`-ийг өөрчлөх ёстой тул SettingsProvider нь MaterialApp-аас заавал дээр байна.
3. `context.watch`, `context.read`, `context.select`-ийг ашигласан нэг нэг жишээ (файл, мөр):
   > - `watch`: `cart_screen.dart:16` — `final cart = context.watch<CartProvider>();` build()-ийн эхэнд; сагсны аль ч өөрчлөлтөд жагсаалт, нийт дүн дахин зурагдана.
   > - `read`: `cart_screen.dart:138` — `onPressed: () => context.read<CartProvider>().decrease(product.id)`; товч дарах callback дотор зөвхөн арга дуудна, сонсох шаардлагагүй.
   > - `select`: `home_shell.dart:18` — `context.select<CartProvider, int>((c) => c.totalQuantity)`; HomeShell бүх табыг агуулдаг том виджет тул зөвхөн Badge-ийн тоо өөрчлөгдөхөд л rebuild хийнэ (жишээ нь үнэ, бусад талбар өөрчлөгдөхөд биш). Мөн `product_detail_screen.dart:34` дээр зүрхний төлөвийг `select`-ээр уншсан.

### F1. Туршилт

| Үйлдэл | Юу болсон бэ? Яагаад? |
|---|---|
| Каталогт хайлт бичээд Сагс таб руу шилжиж, буцаж Каталог руу | Хайлтын текст, шүүлтийн үр дүн, scroll хэвээр үлдсэн. `StatefulShellRoute.indexedStack` таб бүрт тусдаа Navigator үүсгэж, бүгдийг нь IndexedStack-д байлгадаг тул `_CatalogScreenState` устдаггүй. |
| Каталог → бараа → Android back товч | Дэлгэрэнгүй дэлгэц хаагдаж, каталог (хайлт, scroll-той нь) буцаж гарсан. `context.push` нь дэлгэрэнгүйг стекийн дээр нэмсэн тул back нь зөвхөн дээд дэлгэцийг pop хийнэ. Дэлгэрэнгүй дэлгэц shell-ийн гадна тул NavigationBar-гүй харагдсан. |
| Дэлгэрэнгүйд "Сагсанд нэмэх" 3 удаа → NavigationBar-ийн Badge | Товч бүрт "Сагсанд нэмэгдлээ" SnackBar гарч, товчны текст "Сагсанд нэмэх (3)" болсон; буцаж гарахад Сагс табын Badge 3 болсон. `CartProvider.add` → `notifyListeners()` дуудахад watch/select хийсэн бүх виджет (HomeShell-ийн Badge, CartScreen, дэлгэрэнгүйн товч) зэрэг шинэчлэгддэг. |
| Харанхуй горим асаагаад hot restart (R) | Hot restart хийхэд харанхуй горим унтарч, гэрэл горимд буцсан (сагс, дуртай бараа ч хоосорсон). Provider-ууд зөвхөн санах ойд (RAM) хадгалдаг; restart нь `main()`-аас эхэлж бүх provider-ийг шинээр үүсгэдэг тул `_themeMode = ThemeMode.light` анхны утгаа авна. Лаб 5-д локал хадгалалтаар шийднэ. |

---

## Лаборатори 4

![catalog](screenshots/lab4_catalog.png)
![login](screenshots/lab4_login.png)

- `flutter test test/lab4_test.dart`: 25 / 25
- Бонус: B1 (sealed төлөв — `lib/providers/catalog_state.dart`) хийсэн · B2 (skeleton — `lib/widgets/skeleton_grid.dart`) хийсэн
- `AndroidManifest.xml`-д `INTERNET` зөвшөөрөл нэмсэн, `http` сан нэмсэн, `lab2_test.dart`, `lab3_test.dart` устгасан

### D9. Сүлжээгүй туршилт

| Нөхцөл | Юу харагдсан бэ? |
|---|---|
| Airplane mode асаагаад каталогийг доош татах (refresh) | Жагсаалт арилж, үүлэн дүрс, "Интернэт холболтоо шалгана уу." мессеж ба "Дахин оролдох" товч гарсан. `_send` нь `http.ClientException`-ийг барьж `ApiException` болгосон, `refresh()` нь `_error`-д бичиж бараагаа цэвэрлэсэн. |
| Airplane mode асаалттай байхад шинэ бараа нээх | Дэлгэрэнгүй дэлгэц эхлээд spinner, дараа нь "Интернэт холболтоо шалгана уу." ба "Дахин оролдох" товч харуулсан (`ApiException(:final message)` case). Апп унаагүй. |
| Airplane mode унтраагаад "Дахин оролдох" дарах | Эхлээд саарал skeleton картууд анивчиж, дараа нь эхний 20 бараа ачаалагдсан. |
| Хайлтад "zzzz" гэж бичих | 0.4 сек хүлээгээд "Бараа олдсонгүй" гэсэн текст гарсан (сервер `products: []`, `total: 0` буцаасан → `CatalogEmpty`). |

### Асуулт

1. `ApiClient._send()` ямар 3 төрлийн алдааг `ApiException` болгодог вэ? Аль нь `statusCode`-тэй вэ?
   > (1) `TimeoutException`: сервер `timeout` (10 сек) дотор хариу өгөөгүй → "Сервер хариу өгсөнгүй...". (2) `http.ClientException`: интернэт байхгүй, DNS олдохгүй гэх мэт сүлжээний алдаа → "Интернэт холболтоо шалгана уу.". (3) Сервер хариу өгсөн ч status code 200–299 биш (400, 401, 404, 500...) → серверийн `message` эсвэл "Алдаа гарлаа (код)". Зөвхөн 3 дахь нь `statusCode`-тэй, учир нь эхний хоёрт серверээс хариу огт ирээгүй.
2. `HomeScreen`-д Future-ийг яагаад `build()` биш `initState()`-д үүсгэсэн бэ?
   > `build()` олон дахин дуудагддаг (theme солих, provider өөрчлөгдөх, дэлгэц эргүүлэх). Future-ийг тэнд үүсгэвэл rebuild бүрт шинэ HTTP хүсэлт явж, `FutureBuilder` шинэ Future авах бүрт spinner руу буцна. `initState()` нь State үүсэхэд ганц удаа ажилладаг тул хүсэлт нэг л удаа явна. Дахин ачаалахыг хүсвэл "Дахин оролдох" дээр `setState(() => _featured = _load())` гэж шинэ Future онооно.
3. `loadMore()`-ийн эхний мөрийн шалгалтыг хасвал юу болох вэ?
   > Scroll хийх бүрт `_onScroll` олон удаа дуудагдана. Шалгалтгүй бол өмнөх хүсэлт дуусаагүй байхад ижил `skip`-тэй хэд хэдэн хүсэлт явж, нэг хуудас давхар нэмэгдэнэ (тест 5.3: 2 хүсэлт явж 60 бараа болно). Мөн `hasMore == false` үед ч хоосон хүсэлт явж, алдаатай үед зогсолтгүй давтагдана.
4. Debounce-гүй бол хайлтад "iphone" гэж бичихэд хэдэн хүсэлт илгээгдэх вэ? Debounce-тэй үед?
   > Debounce-гүй: үсэг бүрт `onChanged` дуудагдах тул 6 хүсэлт (i, ip, iph, ipho, iphon, iphone). Debounce-тэй: үсэг бүр өмнөх `Timer`-ийг цуцалж шинээр 400 мс тоолж эхэлдэг тул бичиж дуусаад 400 мс өнгөрөхөд ганц хүсэлт ("iphone") явна.
5. Release APK-д `INTERNET` зөвшөөрөл яагаад хэрэгтэй вэ?
   > Android апп сүлжээнд гарахын тулд manifest-д `android.permission.INTERNET` зарласан байх ёстой. Flutter debug горимд (`src/debug/AndroidManifest.xml`) hot reload-д зориулж энэ зөвшөөрлийг автоматаар нэмдэг тул `flutter run` дээр ажиллана. Release APK зөвхөн `src/main/AndroidManifest.xml`-ийг ашигладаг тул тэнд нэмээгүй бол бүх хүсэлт `SocketException` болж, апп "Интернэт холболтоо шалгана уу." гэж харуулна.

---

## Лаборатори 5

![checkout](screenshots/checkout.png)
![orders](screenshots/orders.png)

- `flutter test test/lab5_test.dart`: 25 / 25
- `flutter test test/lab4_test.dart`: 25 / 25
- Бонус: B1 (migration v2 — `orders.note`) хийсэн · B2 (сагс хадгалах) хийсэн

### D6. Апп бүрэн хаагаад нээхэд

| Өгөгдөл | Хадгалагдсан уу? | Хаана / яагаад |
|---|---|---|
| Харанхуй горим | Тийм | `shared_preferences`, түлхүүр `theme_mode` = `'dark'`. `SettingsProvider`-ийн constructor уншиж enum болгоно. |
| Дуртай бараа | Тийм | `shared_preferences`, түлхүүр `favorites`. Бараа бүр `Product.toJson()` → JSON текст тул сүлжээгүй үед ч харагдана. |
| Нэвтрэлт | Тийм (токен хүчинтэй бол) | Токен `flutter_secure_storage`-д. Апп нээгдэхэд `restore()` токеноор `/auth/me` дуудаж хэрэглэгчийг сэргээнэ. Токен 60 минут хүчинтэй; 401 ирвэл устгаж, дахин нэвтрэхийг шаардана. |
| Сагс | Тийм (Бонус B2) | `shared_preferences`, түлхүүр `cart`: мөр бүр `{product, quantity}` JSON. Бонусгүй бол зөвхөн санах ойд байх тул хоосорно. |
| Захиалгын түүх (цуцалсан төлөв) | Тийм | SQLite `shoplite.db`: `orders`, `order_items` хүснэгт. Цуцлахад `orders.status = 'cancelled'` болж шинэчлэгдэнэ. |

### Асуултууд

1. Токеныг яагаад shared_preferences-д биш secure storage-д хадгалсан бэ?
   > `shared_preferences` нь шифрлээгүй энгийн файл тул root хийсэн утас эсвэл нөөц хуулбараас уншиж болно. Токентой хүн нууц үггүйгээр миний нэрээр хүсэлт илгээж чадна. `flutter_secure_storage` нь Android Keystore / iOS Keychain-ийн түлхүүрээр шифрлэж хадгалдаг.
2. `OrderDao.insert` яагаад transaction ашигладаг вэ?
   > Нэг захиалга `orders`-д 1 мөр, `order_items`-д хэд хэдэн мөр бичдэг. Transaction нь "бүгд эсвэл юу ч үгүй": дундуур нь алдаа гарвал бүгд буцаагдаж (rollback), бараагүй хагас захиалга үлдэхгүй. Дотор нь зөвхөн `txn` ашиглана, `_db` ашиглавал transaction дуусахыг хүлээж гацна.
3. `where: 'id = ?', whereArgs: [id]` нь `'id = $id'`-ээс юугаараа дээр вэ?
   > `?`-ийн утга SQL кодоос тусдаа дамждаг тул хэрэглэгчийн оруулсан текст хэзээ ч SQL команд болж ажиллахгүй (SQL injection-оос хамгаална). Мөн хашилт `'` зэрэг тэмдэгтийг өөрөө зөв боловсруулна.
4. Хэрэглэгчийн утсанд апп аль хэдийн суусан байхад `orders` хүснэгтэд багана нэмэх шаардлага гарвал юу хийх вэ?
   > `onCreate` зөвхөн сан анх үүсэхэд ажилладаг тул migration бичнэ: `_dbVersion`-ийг 1 → 2 болгож, `onUpgrade`-д `if (oldVersion < 2) ALTER TABLE orders ADD COLUMN note TEXT` ажиллуулна. Хуучин захиалгууд устахгүй, `note` нь `NULL` болно. Шинэ суулгалтад зориулж `onCreate`-д мөн нэмнэ (Бонус B1).

### Бонус B2. Хуучирсан үнэ

Сагсанд барааны хадгалсан үеийн хуулбар (үнэ, нөөцтэй нь) үлддэг тул хэдэн өдрийн дараа нээхэд үнэ хуучирсан байж болно. Одоогийн хувилбар хадгалсан үнийг шууд ашигладаг. Бодит дэлгүүрт апп нээгдэх эсвэл захиалахын өмнө бараа бүрийг `/products/:id`-аас дахин авч, үнэ, нөөцийг шинэчлээд өөрчлөгдсөн бол хэрэглэгчид мэдэгдэх ёстой; эцсийн үнийг сервер тооцно.

---

## Лаборатори 6 — Firebase

| Бүртгэл | Үүлэн захиалга | Push мэдэгдэл |
|---|---|---|
| ![](screenshots/account.png) | ![](screenshots/cloud_orders.png) | ![](screenshots/push.png) |

![Firestore Console](screenshots/firestore_console.png)
![Rules Playground](screenshots/rules_playground.png)

> Firebase Console-ийн шинэ хувилбарт Rules Playground самбар хасагдсан («Develop & Test» → Emulator Suite) тул publish хийгдсэн rules-ийг харуулав. Өөр uid-тай хэрэглэгч `isOwner(uid)` нөхцөлөөр Deny авна.

- Firebase төслийн id: `shoplite-baasanbat`
- `flutter test test/lab6_test.dart`: 27 / 27
- `flutter test test/lab4_test.dart test/lab5_test.dart`: 50 / 50
- `flutter analyze`: No issues found
- Бонус: B3 (offline badge) хийсэн — `snapshots(includeMetadataChanges: true)`-ийн `doc.metadata.hasPendingWrites` үнэн бол «Үүлэн» табын захиалгад «⏳ илгээгдээгүй» тэмдэг гарна.

### Архитектур — `data/firebase/` давхарга

- `cloud_auth_repository.dart` — Firebase Authentication-ийг боож, `FirebaseAuthException`-ийг монгол мессежтэй `CloudAuthException` болгоно.
- `order_cloud_repository.dart` — `users/{uid}/orders/{cloudKey}`: upload (set), uploadAll (batch), watch (snapshots), updateStatus.
- `favorites_cloud_repository.dart` — `users/{uid}/favorites/{productId}`.
- `push_messaging.dart` — `PushMessaging` interface (FCM / тестийн fake), `routeFromData` (allow-list), `PushTokenRepository` (`users/{uid}.fcmTokens`).
- Repository бүр `FirebaseAuth` / `FirebaseFirestore`-ийг constructor-оор авдаг тул тестэд `MockFirebaseAuth`, `FakeFirebaseFirestore` өгнө. Firebase тохируулаагүй үед provider-ууд `null` repository-тэй үүсч (`isAvailable == false`), апп Лаб 5 шиг офлайн ажиллана.

### G2. Хоёр төхөөрөмжийн туршилт

| Алхам | Хүлээгдэж буй | Бодит үр дүн |
|---|---|---|
| А утсанд захиалга хийх | Б утасны «Үүлэн» табд секундийн дотор гарна | |
| Б утсанд цуцлах | А утсанд төлөв шинэчлэгдэнэ | |
| Онгоцны горимд захиалга хийх | Сүлжээ орж ирэхэд Firestore-д очно | |
| Өөр хэрэглэгчээр нэвтрэх | Өмнөх хэрэглэгчийн захиалга харагдахгүй | |

### Асуултууд

1. `upload()` яагаад `add()` биш `doc(order.cloudKey).set()` ашигладаг вэ?
   > `add()` дуудах бүрт санамсаргүй шинэ id үүсгэдэг тул сүлжээ тасраад дахин оролдох, эсвэл «үүл рүү хуулах»-ыг 2 дарахад нэг захиалга 2 баримт болж давхардана. `cloudKey` нь `createdAt`-ийн микросекунд ба локал id-аас тогтдог (тогтмол), тиймээс `set()` нь ижил баримтыг дарж бичнэ — хэдэн удаа дуудсан ч үр дүн нэг (idempotent).
2. SQLite-д захиалгын мөрүүд тусдаа хүснэгтэд, Firestore-д нэг баримт дотор массив байна. Яагаад?
   > SQLite нь relational — `JOIN`-оор хоёр хүснэгтийг нэг асуулгаар нийлүүлж чаддаг. Firestore нь NoSQL баримтын сан, `JOIN` байхгүй; мөрүүдийг тусдаа collection-д хадгалбал захиалга бүрт нэмэлт уншилт (мөнгө, хугацаа) шаардана. Захиалгын мөрүүд үргэлж захиалгатайгаа хамт уншигддаг, тоо нь бага тул баримт дотор массив болгох (denormalization) нь нэг уншилтаар бүгдийг авах, атомараар бичих боломж өгнө.
3. `firebase_options.dart`-ийг нийтэд ил репод байршуулахад аюулгүй юу? Өгөгдлийг юу хамгаалдаг вэ?
   > Аюулгүй. Доторх `apiKey`, `appId`, `projectId` нь нууц түлхүүр биш — аппыг аль Firebase төсөлтэй холбохыг зааж буй тохиргоо бөгөөд APK-г задлахад ч харагддаг. Өгөгдлийг **Security Rules** хамгаална: `request.auth.uid == uid` нөхцөлөөр хэрэглэгч зөвхөн өөрийн `users/{uid}` мод руу хандана, захиалгын `status`, `items`, `total`-ийг шалгана. Нэмэлтээр App Check, API key-ийн хязгаарлалт ашиглаж болно.
4. Хэрэглэгч гарахад FCM токеныг яагаад `users/{uid}`-ээс хасах ёстой вэ?
   > Токен нь хэрэглэгчийг биш, тухайн төхөөрөмж дээрх аппыг заадаг. Хасахгүй бол А хэрэглэгч гарч, Б хэрэглэгч тэр утсанд нэвтэрсэн ч сервер А-гийн захиалгын мэдэгдлийг тэр токен руу илгээсээр байна — Б нь А-гийн хувийн мэдээллийг харна. Тиймээс `bindUser`-д өмнөх uid-аас `arrayRemove`, шинэ uid-д `arrayUnion` хийнэ.
5. Мэдэгдлийн `data.route`-ийг шалгалгүйгээр `router.go()`-д дамжуулбал ямар эрсдэлтэй вэ?
   > Мэдэгдлийн `data`-г илгээгч бүрэн удирддаг (Console, сервер, алдагдсан түлхүүр). Шалгахгүй бол `/admin` гэх мэт байх ёсгүй эсвэл дотоод дэлгэц рүү, буруу параметртэй зам руу (`/product/abc`) шилжиж апп алдаа заах, `https://...` гэх мэт гадаад холбоос оруулах боломжтой. `routeFromData` нь зөвшөөрөгдсөн замын жагсаалт (allow-list) ба `^/product/\d+$` загвараар л шилжүүлж, бусад үед `null` буцаана.

## Эцсийн төсөл (v1.0)

### Screenshot

| Каталог | Дэлгэрэнгүй | Сагс |
|---|---|---|
| ![](screenshots/catalog.png) | ![](screenshots/detail.png) | ![](screenshots/cart.png) |

| Захиалгын форм | Захиалгын түүх | Харанхуй горим |
|---|---|---|
| ![](screenshots/checkout.png) | ![](screenshots/orders.png) | ![](screenshots/dark.png) |

### Ажиллуулах

    cd shoplite
    flutter pub get
    flutter run              # emulator / утас
    flutter test             # бүх тест (Лаб 4–6 + test/own/)
    flutter test test/own/   # зөвхөн өөрийн тест
    flutter build apk --release --split-per-abi
    # → build/app/outputs/flutter-apk/app-arm64-v8a-release.apk

Туршилтын хэрэглэгч (dummyjson.com): **emilys** / **emilyspass**

Хувилбар: `version: 1.0.0+10` (1.0.0 = versionName, 10 = versionCode). Аппын нэр `ShopLite`, `INTERNET` зөвшөөрөл main `AndroidManifest.xml`-д. Release APK (arm64-v8a) ≈ 20 MB.

### Архитектур

    lib/
    ├── main.dart, app.dart   # эхлэл: Firebase init, provider-уудыг угсрах (DI), MaterialApp.router
    ├── firebase_options.dart # flutterfire-ийн үүсгэсэн Firebase тохиргоо
    ├── core/                 # router (go_router + redirect), theme, validators, catalog_utils
    ├── models/               # Product, ProductPage, Cart, Order, OrderStatus, User, CloudUser
    ├── data/                 # ApiClient (http), ProductRepository, AuthRepository
    │   ├── local/            # sqflite (AppDatabase, OrderDao), secure storage (TokenStorage)
    │   └── firebase/         # Firebase Auth, Firestore захиалга/дуртай, FCM push
    ├── providers/            # ChangeNotifier: Auth, Catalog, Cart, Favorites, Orders, Settings, Cloud*, Push
    ├── screens/              # дэлгэцүүд: login, catalog, detail, cart, checkout, orders, account, profile
    └── widgets/              # дахин ашиглах виджет: ProductCard, PriceTag, ErrorView, SkeletonGrid…

- **Presentation** (screens, widgets, providers): UI ба төлөв. Дэлгэц нь зөвхөн provider-ыг `watch` / `read` хийнэ; http, SQL, Firestore-ийг шууд дууддаггүй.
- **Domain** (models): бизнесийн өгөгдөл ба тооцоо (discountedPrice, Order.total, OrderStatus.next).
- **Data** (data, data/local, data/firebase): өгөгдлийн эх сурвалж. Repository нь API / SQLite / Firestore-ийг нууж, provider-т модель буцаана. Provider-ууд repository-г constructor-оор авдаг тул тестэд mock / fake өгч болно.

### Өөрийн тест (test/own/)

| Файл | Төрөл | Юуг шалгадаг вэ |
|---|---|---|
| example_test.dart | unit | OrderStatus.next: pending → paid → shipped → delivered |
| models_test.dart | unit (4) | Product.fromJson дутуу талбар; discountedPrice тоймлолт; Cart нөөц хэтрэхэд өөрчлөгдөхгүй; Order.fromCart total = бараа + хүргэлт |
| logic_test.dart | unit (6) | validatePhone, validateAddress; gridColumnCount 600/900 хил; filterProducts ангилал+хайлт; CartProvider notifyListeners ба нөөц хэтрэхэд listener дуудагдахгүй |
| widgets_test.dart | widget (4) | ProductCard хөнгөлөлтийн шошго / «Дууссан»; ErrorView «Дахин оролдох» → onRetry; CartScreen хоосон төлөв |
| catalog_provider_mock_test.dart | mocktail (4) | MockProductRepository → CatalogProvider: refresh skip 0, loadMore skip, ApiException → CatalogFailed, хайлтын debounce |

`flutter test test/own/`: 19 тест, бүгд ✓ · Лаб 4–6: 77 тест ✓ · `flutter analyze`: No issues found!

### Мэдэгдэж буй дутагдал, цааш хийх зүйл

- Аппын icon Flutter-ийн анхдагч хэвээр (flutter_launcher_icons хийгээгүй).
- Release APK debug түлхүүрээр гарын үсэг зурсан (өөрийн keystore үүсгээгүй).
- Хоёр төхөөрөмж дээр зэрэг Firestore синхрончлолыг (Лаб 6 G2) туршаагүй.
- dummyjson.com нь жинхэнэ захиалга хадгалдаггүй — захиалга зөвхөн SQLite болон Firestore-д.
- Каталогт офлайн кэш байхгүй: сүлжээгүй үед алдааны төлөв харуулна (дуртай бараа, түүх офлайн ажиллана).
