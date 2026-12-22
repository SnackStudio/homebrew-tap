cask "pistachio" do
  version "0.8.0"
  sha256 "f855dda95127bdf9c9be2b63a478c9bcba52532cbc8a9df3c1f8961bb27e962a"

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
