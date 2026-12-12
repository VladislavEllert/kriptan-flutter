{{flutter_js}}
{{flutter_build_config}}

async function start() {
  if ("serviceWorker" in navigator) {
    try {
      await navigator.serviceWorker.register("offline.js");
      await navigator.serviceWorker.ready;
    } catch (error) {
      console.warn("Offline app files are unavailable", error);
    }
  }
  _flutter.loader.load({config: {canvasKitBaseUrl: "canvaskit/"}});
}

start();
