async function heliumManifest() {
  try {
    const response = await fetch('https://raw.githubusercontent.com/ScoopInstaller/Extras/master/bucket/helium.json')
    if (!response.ok)
      return new Response('Helium manifest unavailable', { status: 502 })

    const manifest = await response.json()
    // 让命令行、快捷方式和 Windows 协议关联使用同一个默认数据目录。
    manifest.bin = [
      ['chrome.exe', 'helium'],
    ]
    manifest.shortcuts = [
      ['chrome.exe', 'Helium'],
    ]
    delete manifest.persist
    return Response.json(manifest)
  }
  catch {
    return new Response('Helium manifest unavailable', { status: 502 })
  }
}

export default {
  async fetch(request, env) {
    if (new URL(request.url).pathname === '/helium.json')
      return heliumManifest()

    return env.ASSETS.fetch(request)
  },
}
