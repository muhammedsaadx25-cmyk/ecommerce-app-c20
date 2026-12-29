# Flutter E-Commerce App Rules

Project-specific engineering guidelines derived from the `ecommerce-app-c20` codebase (`lib/core`, `lib/features`, `pubspec.yaml`, `analysis_options.yaml`).

---

## 1. Architecture & Directory Layout

Use **feature-first Clean Architecture** under `lib/features/<feature>/` alongside shared infrastructure in `lib/core/`:

- **`data/`**
  - `data_source/`: Abstract remote/local data source interfaces.
  - `data_source_impl/`: Concrete implementations (e.g., `Dio` API clients) catching low-level exceptions and throwing `RemoteException` / `LocalException` from `lib/core/custom_exceptions/app_exception.dart`.
  - `model/`: JSON DTOs with `fromJson` constructors and `to<Name>Entity()` mapper methods.
  - `repo_impl/`: Repository implementations mapping DTOs to domain entities and catching `AppException` subclasses.
  - `local/`: Secure local persistence helpers (e.g., `CacheManger` using `FlutterSecureStorage`).
- **`domain/`**
  - `entities/`: Pure Dart business entities. Must not import Flutter UI, `Dio`, or data models.
  - `repo/`: Abstract repository contracts returning `Future<Either<SuccessType, String>>`.
  - `usecases/`: Single-purpose classes exposing `invoke(...)` that delegate to repository contracts.
- **`presentation/`**
  - `<feature>_cubit/` or `view_model/`: `Cubit<State>` and `sealed class` states.
  - `screens/` (or `view/`): Screen widgets.
  - `widgets/`: Feature-local reusable widgets.
- **`lib/core/`**: Dependency injection (`di/`), `RegisterModule` (`register_modules/`), exceptions (`custom_exceptions/`), design tokens (`resources/`), routing (`routes_manager/`), dialogs/toasts (`utils/`), and shared widgets (`widget/`).

**Boundary rules:**
- `presentation/` must depend on `domain/` entities and use cases—never import `Dio` or call data sources directly.
- Never place business logic or network calls inside widgets.

---

## 2. Error Handling & `dartz` `Either` Convention

This project uses `dartz` with **`Left` for success** and **`Right` for `String` error messages**:

```dart
Future<Either<CartEntity, String>> getCart({required String token});
Future<Either<void, String>> addToCart({required String productId, required String token});
```

- Keep this `Either<Success, String>` ordering consistent across all new repositories, use cases, and `.fold((data) ..., (message) ...)` handlers in Cubits.
- In `data_source_impl/`, always wrap `Dio` calls in `try/catch`, extract `exception.response?.data['message']` when `exception is DioException`, and throw `RemoteException(message: message ?? '...')`.
- In `repo_impl/`, catch `RemoteException` and return `right(exception.message)`.

---

## 3. Dependency Injection (`get_it` + `injectable`)

- Register concrete implementations with `injectable` annotations:
  - Data sources & repositories: `@Singleton(as: Interface)` or `@Injectable(as: Interface)`.
  - Use cases: `@singleton` or `@injectable`.
  - Cubits / ViewModels: `@injectable` (never `@singleton` when managed by `BlocProvider(create: ...)`, so closing a screen does not close a shared singleton).
- Network `Dio` is provided by `RegisterModule` in `lib/core/register_modules/register_module.dart` with `baseUrl: RemoteConstant.baseURL`.
- Resolve dependencies via `getIt.get<T>()` from `lib/core/di/di.dart`.
- After adding or changing any `@injectable` / `@singleton` annotations, regenerate `lib/core/di/di.config.dart`:
  ```bash
  dart run build_runner build
  ```

---

## 4. State Management (`flutter_bloc`)

- Use `Cubit<State>` with a `sealed class <Feature>State {}` and explicit state classes in the same file:
  - `<Feature>InitialState`
  - `<Action>LoadingState`
  - `<Action>SuccessState` (carrying domain entities when needed)
  - `<Action>ErrorState` (carrying `final String message`)
- Scope `BlocProvider` appropriately:
  - Screen-local Cubits (e.g., `ProductsCubit`, `CategoriesCubit`): `BlocProvider(create: (_) => getIt.get<...>())` on the screen/tab.
  - Cross-screen Cubits (e.g., `CartCubit`): provide above `MaterialApp` in `lib/main.dart` so product listing, product details, and cart screens share the same state.
- When updating or removing items in an already-loaded view (e.g., `CartScreen`), cache the latest entity on the Cubit (e.g., `currentCart`) and use `BlocConsumer` so inline loading/error states show feedback without wiping out the rendered list.
- Avoid putting a `BlocListener` inside individual `GridView` / `ListView` item widgets for a shared Cubit (e.g., `CustomProductWidget`); place one listener at the parent screen level (`ProductsScreen`) so a single action triggers only one toast/dialog.

---

## 5. Networking, Auth Token & API Parsing Rules

- Keep endpoint constants in `RemoteConstant` (`lib/core/resources/constants_manager.dart`) and token persistence in `CacheManger` (`lib/features/auth/data/local/cache_manager.dart`).
- Pass auth tokens via `Options(headers: {'token': token})`.
- Always keep `RemoteConstant.token` and `CacheManger` synchronized on login and logout, and resolve tokens safely in Cubits before authenticated calls:
  ```dart
  RemoteConstant.token ??= await CacheManger.getToken();
  ```
- **Cart ID rule**: In `/cart` responses, `CartItem._id` is the cart subdocument ID, whereas `PUT /cart/{productId}` and `DELETE /cart/{productId}` require the **product ID** (`CartItemProductEntity.id`, parsed as `json['id'] ?? json['_id']`). Never send `CartItem.id` to update or remove endpoints.
- **Defensive JSON parsing**: Cast numeric API fields safely with `(json['field'] as num?)?.toInt()` or `.toDouble()` so backend `int`/`double` variations never throw `TypeError`.

---

## 6. UI, Styling, Responsiveness & Navigation

- **Responsiveness**: The app initializes `ScreenUtilInit` with `designSize: Size(430, 932)` in `lib/main.dart`. Use `.w`, `.h`, `.sp`, and `.r` consistently.
- **Design tokens**:
  - Colors: `ColorManager` (`lib/core/resources/color_manager.dart`). Use `.withValues(alpha: ...)` instead of deprecated `.withOpacity(...)`.
  - Typography: `getLightStyle`, `getRegularStyle`, `getMediumStyle`, `getSemiBoldStyle`, `getBoldStyle` (`lib/core/resources/styles_manager.dart`).
  - Spacing/Sizes: `AppPadding`, `AppMargin`, `AppSize` (`lib/core/resources/values_manager.dart`).
  - Assets: `ImageAssets`, `IconsAssets`, `SvgAssets` (`lib/core/resources/assets_manager.dart`).
- **Images & Tap Targets**:
  - Render remote URLs with `CachedNetworkImage` (providing `placeholder` and `errorWidget`) or guard asset vs network paths explicitly; never pass an HTTP URL to `Image.asset`.
  - Give icon images explicit `width` and `height` so hit-testing works reliably before image decoding completes.
- **Feedback**: Use `DialogUtils` (`showLoading`, `hideDialog`, `showToast`, `showDialogMessage`) from `lib/core/utils/dialog_utils.dart`.
- **Navigation**: Register all route constants in `Routes` (`lib/core/routes_manager/routes.dart`) and handle them in `RouteGenerator` (`lib/core/routes_manager/route_generator.dart`). Never navigate to a route that casts `settings.arguments` without passing the expected argument.
- **Custom counter widget**: `ProductCounter` (`lib/core/widget/product_counter.dart`) passes the **current** `productCounter` value to `add` and `remove` callbacks; callers must compute `value + 1` or `value - 1` (and guard `value > 1` or remove when decrementing from `1`).

---

## 7. Code Quality, Linting & Testing

- Conform to `package:flutter_lints/flutter.yaml` (`analysis_options.yaml`):
  - Name new Dart files using `lower_case_with_underscores.dart`.
  - Do not leave unused imports, unused variables, or `print` calls in production code.
  - Prefer `final` fields on `StatelessWidget` / `StatefulWidget` (`@immutable`).
- **Verification after changes**:
  - Run `flutter analyze` and `flutter test` after code modifications.
  - Write unit tests for Cubits and data mappers (faking repositories) and widget tests for screens (using `ScreenUtilInit`, `BlocProvider.value`, and mocking `PonnamKarthik/fluttertoast` channel calls when toasts are triggered).
