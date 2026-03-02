'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "766f894ffe632e70e79d499540d03822",
"assets/AssetManifest.bin.json": "b64279cab6174f7983916e3a39b8efab",
"assets/AssetManifest.json": "9f4088b1055ef43e85c59316f6cf678b",
"assets/assets/images/aluminium_foil.png": "04c906da92d9916fab7e44f07f3f8452",
"assets/assets/images/Apple_core.png": "fedab48255519e2806c4c5fac166cfd0",
"assets/assets/images/banana_peel.png": "740c4288e40198ee864c6dadc6a70d8c",
"assets/assets/images/battery.png": "3fb86b0a20df49f67566eaebcbca8af2",
"assets/assets/images/broken_ceramic.png": "b988e5a74ca35f4b02db12b11ed31fd5",
"assets/assets/images/cardboard_box.png": "b4557b4bf87b8616ed0a7ed980f21bc7",
"assets/assets/images/ceramic_plate.png": "8ded186422a443e3f6ba72076e2ef3d8",
"assets/assets/images/Cleaning_chemical_bottle.png": "455c4490940ce6cbbe0f8a628b865144",
"assets/assets/images/Coffee_grounds.png": "c277bfe3390a9ed977799f0a3fee54ee",
"assets/assets/images/Disposable_cutlery.png": "65580f3f9c0c35ac5fda13ce8aa67159",
"assets/assets/images/Eggshells.png": "0961029337cac7b6f290e4633a05c8d7",
"assets/assets/images/Electronics.png": "ae073a440dc4af782cd1f85bf488ef03",
"assets/assets/images/expired_chemicals.png": "aff3174c2fdfb8ce5cc3ce0a096cf217",
"assets/assets/images/E_waste.png": "e0043421213e44f78d26cc6d7c23e118",
"assets/assets/images/Fluorescent_tube.png": "1620f982bc457f17882fcf47843351fa",
"assets/assets/images/Foil_wrap.png": "3a4ece76f0b8f923c592831ace924082",
"assets/assets/images/Food_packaging_wrap.png": "f273945fc92eabb0ad7fe069ce29cf38",
"assets/assets/images/food_waste.png": "cd582da582f2ac04251e6516edbd5678",
"assets/assets/images/glass_jar.png": "7e2d9ab9df166f146349b806657c0d87",
"assets/assets/images/Grass_clippings.png": "3a66e528e4279bd320af49c1be240f23",
"assets/assets/images/Light_bulb.png": "b049d3ed95eaf4e2cdbcd91cab689110",
"assets/assets/images/medicine_waste.png": "44f017e7ea5213c829fa85bd92e4e270",
"assets/assets/images/Metal_spoon.png": "8f6ab4b90a94b6a45b3a14c93e83b846",
"assets/assets/images/Milk_jug.png": "940581a51f0dee62f948cbca08b36faf",
"assets/assets/images/Motor_oil_bottle.png": "83cb7640679dfaf00e2f7681ffa45bf2",
"assets/assets/images/Nails.png": "996c25635c02eb9be3231f53ed62b3e5",
"assets/assets/images/Orange_peel.png": "b3ace51a95b679a8e98563027fe2cb5e",
"assets/assets/images/Paint_can.png": "b896790b1a972727fc4222e2e9524ef7",
"assets/assets/images/paper.png": "31d1df82d5bebe79420fc12017411a5f",
"assets/assets/images/Pesticide_container.png": "3a36b37ef8331a6752ec54dc85266770",
"assets/assets/images/Plastic_bag.png": "d98a60abfbbbf2f2061fc40469759565",
"assets/assets/images/plastic_bottle.png": "0d539d4ea4859a38d3de67717d58ce5b",
"assets/assets/images/Shampoo_bottle.png": "d4d2842e8ef07193381c496481963013",
"assets/assets/images/Soda_can_ring.png": "479e487eb37f7a7b72a7a555dd2c1785",
"assets/assets/images/Steel_food_tin.png": "73e48fd8e236ccc92de95aa066a3924c",
"assets/assets/images/Syringe.png": "1fc2e83111c009df2740bb50156d165f",
"assets/assets/images/Tea_bags.png": "ff5d7a41fe7cfe225f5c08546bb3e785",
"assets/assets/images/Vegetable_scraps.png": "7ebe0b6d5fcc7cce503ba3ab61181601",
"assets/assets/images/Yogurt_cup.png": "266068790020e5e916351af3230044b1",
"assets/FontManifest.json": "dc3d03800ccca4601324923c0b1d6d57",
"assets/fonts/MaterialIcons-Regular.otf": "a734c220eecd3d40a4f3e0faf451b571",
"assets/NOTICES": "8adc9dba3ff1f8c9aad5ce2c743a0089",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"canvaskit/canvaskit.js": "140ccb7d34d0a55065fbd422b843add6",
"canvaskit/canvaskit.js.symbols": "58832fbed59e00d2190aa295c4d70360",
"canvaskit/canvaskit.wasm": "07b9f5853202304d3b0749d9306573cc",
"canvaskit/chromium/canvaskit.js": "5e27aae346eee469027c80af0751d53d",
"canvaskit/chromium/canvaskit.js.symbols": "193deaca1a1424049326d4a91ad1d88d",
"canvaskit/chromium/canvaskit.wasm": "24c77e750a7fa6d474198905249ff506",
"canvaskit/skwasm.js": "1ef3ea3a0fec4569e5d531da25f34095",
"canvaskit/skwasm.js.symbols": "0088242d10d7e7d6d2649d1fe1bda7c1",
"canvaskit/skwasm.wasm": "264db41426307cfc7fa44b95a7772109",
"canvaskit/skwasm_heavy.js": "413f5b2b2d9345f37de148e2544f584f",
"canvaskit/skwasm_heavy.js.symbols": "3c01ec03b5de6d62c34e17014d1decd3",
"canvaskit/skwasm_heavy.wasm": "8034ad26ba2485dab2fd49bdd786837b",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter.js": "888483df48293866f9f41d3d9274a779",
"flutter_bootstrap.js": "f3973dd068ff168702f3ceda87afb67d",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "584e0913be6bf33bc882f4f1ac2548b1",
"/": "584e0913be6bf33bc882f4f1ac2548b1",
"main.dart.js": "29b70a3b495ae8cdf8b6f75fa2a0416d",
"manifest.json": "9de75c5887a58fcd3e0d8864ea660855",
"version.json": "6ce9e0f78aedc3c125a4b48b02b1575f"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
