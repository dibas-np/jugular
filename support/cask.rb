cask "jugular" do
  version "VERSION"
  sha256 "SHA256"

  url "https://github.com/dibas-np/jugular/releases/download/v#{version}/Jugular.dmg"
  name "Jugular"
  desc "Window switcher with Dock previews"
  homepage "https://github.com/dibas-np/jugular"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Jugular.app"

  uninstall quit: "com.dibas.Jugular"

  zap trash: [
    "~/.config/jugular",
    "~/Library/Preferences/com.dibas.Jugular.plist",
  ]
end
