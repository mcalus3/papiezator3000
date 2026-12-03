const params = new URLSearchParams(self.location.search)
const scriptName = params.get("script") || "./papiezator3000.js"

try {
  const papiezatorModule = await import(scriptName)
  const wasmName = scriptName.replace(".js", "_bg.wasm")

  await papiezatorModule.default(wasmName)
} catch (e) {
  console.error("Papieżator3000 worker failed to initialize:", e)
  throw e
}
