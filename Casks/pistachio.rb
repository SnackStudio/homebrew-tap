cask "pistachio" do
  version "0.7.1"
  sha256 "fb4338c00216e326b5a431ba7f5021cd9369009ee546cb5930192b249792b59a"

  url "https://github.com/SnackStudio/pistachio/releases/download/v#{version}/Pistachio-#{version}.dmg"
  name "Pistachio"
  desc "Development secrets for you and your coding agents"
  homepage "https://secretsinashell.com/"

  livecheck do
    url "https://secretsinashell.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  depends_on macos: :sequoia

  app "Pistachio.app"
  binary "#{appdir}/Pistachio.app/Contents/Helpers/pistachio"
  binary "#{appdir}/Pistachio.app/Contents/Helpers/pistachio", target: "pst"
  binary "#{appdir}/Pistachio.app/Contents/Helpers/pistachio", target: "pist"
  binary "#{appdir}/Pistachio.app/Contents/Helpers/pistachio", target: "lk"
  binary "#{appdir}/Pistachio.app/Contents/Helpers/pistachio", target: "latchkey"

  # Items stay in iCloud Keychain; remove them in the app first if you want them gone.
  zap trash: [
    "~/Library/Application Support/Latchkey",
    "~/Library/Application Support/Pistachio",
    "~/Library/Preferences/io.snackstud.latchkey.plist",
  ]
end
