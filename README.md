# Huawei Map Kit App

[![CI](https://github.com/halilozel1903/HuaweiMapKitApp/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/HuaweiMapKitApp/actions/workflows/ci.yml)
![Kotlin 2.5](https://img.shields.io/badge/Kotlin-2.5-7F52FF?logo=kotlin&logoColor=white)
![Android 7.0+](https://img.shields.io/badge/Android-7.0%2B-3DDC84?logo=android&logoColor=white)
![Map Kit 6.15](https://img.shields.io/badge/HMS%20Map%20Kit-6.15-C7000B?logo=huawei&logoColor=white)

![Huawei Map Kit](photos/huawei.png)

A step by step example of [HUAWEI Map Kit](https://developer.huawei.com/consumer/en/hms/huawei-MapKit/) in Kotlin. Map Kit brings Petal Maps to phones without Google services.

| Marker | Its title |
| :---: | :---: |
| <img src="photos/huaweiMapKitScreen1.png" width="260" alt="A map of Istanbul with a red marker"> | <img src="photos/huaweiMapKitScreen2.png" width="260" alt="The marker with the title Huawei Turkey"> |

The pictures are from the first version, on a phone with HMS Core. The route, the circle and the buttons came later.

## What the app does

- Three markers in Istanbul. Tap one to see its title and move the camera there.
- A line through the three places and a circle of 800 meters around the first
- **Map** switches between the normal, satellite and terrain map
- **Traffic** shows how the roads are doing
- **Fit route** shows all three places, **Reset camera** goes back to the start
- **My location** asks for the permission and then moves to where you are

All of it is in [`MainActivity`](app/src/main/java/com/halil/ozel/huaweimapkitapp/MainActivity.kt).

## Set it up

You need a phone with HMS Core and a free Huawei developer account. The app builds without the steps below, but Huawei sends no map until the app belongs to a project.

**1. Create a project.** [Register as a developer](https://developer.huawei.com/consumer/en/), open [AppGallery Connect](https://developer.huawei.com/consumer/en/service/josp/agc/index.html), choose **My projects** and add a project.

<img src="photos/huaweiProject.png" width="600" alt="My projects in AppGallery Connect">

**2. Add an app to the project.** Use a package name of your own, and put the same one into `applicationId` in [`app/build.gradle`](app/build.gradle).

<img src="photos/huaweiApp.png" width="600" alt="The page with My apps and My projects">

**3. Turn on Map Kit** under **Manage APIs**.

<img src="photos/huaweiMapKit.png" width="600" alt="The switch of Map Kit is on">

**4. Add the fingerprint of your signing key.** This prints the SHA-256 of the debug key. Paste it into the app information of the project.

```bash
./gradlew :app:signingReport
```

**5. Download `agconnect-services.json`** from the same page and put it into the `app` folder.

<img src="photos/agconnect.png" width="360" alt="The file in the app folder">

The file holds the secrets of your project. It is in `.gitignore`, so it stays on your computer.

**6. Run the app:**

```bash
git clone https://github.com/halilozel1903/HuaweiMapKitApp.git
cd HuaweiMapKitApp
./gradlew installDebug
```

## Add a map to your own app

The Huawei repository goes into `settings.gradle`:

```groovy
maven { url = 'https://developer.huawei.com/repo/' }
```

The library goes into `app/build.gradle`:

```groovy
implementation 'com.huawei.hms:maps:6.15.1.324'
```

The map goes into the layout:

```xml
<com.huawei.hms.maps.MapView
    android:id="@+id/huaweiMapView"
    android:layout_width="match_parent"
    android:layout_height="match_parent" />
```

And the activity passes its lifecycle on to the `MapView` (`onCreate`, `onStart`, `onResume` and so on) and asks for the map:

```kotlin
binding.huaweiMapView.onCreate(savedInstanceState?.getBundle(MAP_BUNDLE_KEY))
binding.huaweiMapView.getMapAsync { map ->
    val office = LatLng(41.031261, 29.117277)
    map.addMarker(MarkerOptions().position(office).title("Huawei Turkey"))
    map.moveCamera(CameraUpdateFactory.newLatLngZoom(office, 10f))
}
```

## Command line

The `cli` module does the calculations of the map without a phone: distances, the length of a route, the area of a circle and the limits of the camera.

```bash
./gradlew -q :cli:run --args="route"
./gradlew -q :cli:run --args="distance 41.031261 29.117277 41.0082 28.9784"
./gradlew -q :cli:run --args="circle --radius 500"
./gradlew -q :cli:run --args="camera --zoom 12 --tilt 30"
```

`help` lists the commands. `./gradlew :cli:test` runs the tests.

## More

- [Map Kit documentation](https://developer.huawei.com/consumer/en/doc/development/HMSCore-Guides/android-sdk-introduction-0000001050158633)
- [HuaweiPushKitApp](https://github.com/halilozel1903/HuaweiPushKitApp), the same kind of example for push notifications

## License

MIT, see [LICENSE](LICENSE).
