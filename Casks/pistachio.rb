cask "pistachio" do
  version "0.5.0"
  sha256 "2291b56401e0e1002255b170818590a0059bffdac4f98596aaf30fad2fc1a381"

  url "https://github.com/SnackStudio/pistachio/releases/download/v#{version}/Latchkey-#{version}.dmg"
  name "Pistachio"
  desc "Development credentials in iCloud Keychain, filled in when a command starts"
  homepage "https://secretsinashell.com/"

  livecheck do
    url "https://secretsinashell.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  depends_on macos: :sequoia

  app "Latchkey.app"
  binary "#{appdir}/Latchkey.app/Contents/Helpers/latchkey"
  binary "#{appdir}/Latchkey.app/Contents/Helpers/latchkey", target: "lk"
  binary "#{appdir}/Latchkey.app/Contents/Helpers/latchkey", target: "pistachio"

  # Items stay in iCloud Keychain; remove them in the app first if you want them gone.
  zap trash: [
    "~/Library/Application Support/Latchkey",
    "~/Library/Preferences/io.snackstud.latchkey.plist",
  ]
end
