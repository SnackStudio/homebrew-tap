cask "pistachio" do
  version "0.9.0"
  sha256 "6e8c6c4a8730acb5db5de4852bdcdb0ffb24b08a6926c21051d092bf69abdbc0"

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

  # Quit the app before an upgrade or uninstall removes it, so a copy never keeps running from a deleted bundle.
  uninstall quit: "io.snackstud.latchkey"

  # Items stay in iCloud Keychain; remove them in the app first if you want them gone.
  zap trash: [
    "~/Library/Application Support/Latchkey",
    "~/Library/Application Support/Pistachio",
    "~/Library/Preferences/io.snackstud.latchkey.plist",
  ]
end
