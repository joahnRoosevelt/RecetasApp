# Recetas App · Desarrollo de Aplicaciones Móviles II

App iOS con **SwiftUI** y **MVVM** que busca recetas en la API pública de **TheMealDB** y guarda tus recetas favoritas en **Cloud Firestore**, sincronizadas en **tiempo real**.


## Integrantes

| Código | Apellidos y nombres |
|---|---|
| i202507423 | Rodriguez Ramos, Joahn Roosevelt |
| i202501733 | Cruzado Inchaustegui, Sherman Robert |




## Cómo ejecutar

1. Abre `RecetasApp.xcodeproj` con Xcode 16 o superior y espera a que descargue **firebase-ios-sdk 11.15.0**.
2. El `GoogleService-Info.plist` del equipo ya está en la carpeta `RecetasApp` (bundle ID `pe.edu.cibertec.RecetasApp`).
3. Compila con ⌘B y ejecuta con ⌘R.

## Cómo está resuelto

```
RecetasApp/
├─ ContentView.swift                TabView: Recetas y Mis favoritas (inyecta FavoritesViewModel)
├─ ViewModels/RecipesViewModel      P01: LoadState (cargando, error, datos) + loadRecipes() async
├─ ViewModels/FavoritesViewModel    P03 add sin duplicados · P04 startListening / stopListening con remove()
├─ Models/FavoriteRecipe            P03: Codable + @DocumentID
├─ Services/FavoritesService        P03 addDocument(from:) · P04 addSnapshotListener ordenado por addedAt
├─ Views/RecipesView                P01: estados + LazyVGrid + .searchable · P02 NavigationLink(value:)
├─ Views/RecipeDetailView           P02 detalle · P03 botón «Agregar a favoritas»
├─ Views/FavoritesView              P04: lista en tiempo real y estado vacío
├─ Views/RecipeCard, RemoteImage    Tarjeta del grid e imagen con AsyncImage
└─ firestore.rules                  P05: reglas de la colección favorites
```

## Reglas de seguridad (P05)

- Todos pueden **leer** la colección `favorites`.
- Solo se **crean** documentos con los campos `recipeId`, `name`, `category`, `imageURL` y `addedAt`, con sus tipos correctos.
- Nadie puede **editar ni borrar** desde la app.

## API

[TheMealDB](https://www.themealdb.com/api.php), gratis y sin clave. Ejemplo: `https://www.themealdb.com/api/json/v1/1/search.php?s=chicken`
