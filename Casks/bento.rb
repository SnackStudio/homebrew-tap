cask "bento" do
  version "0.1.0"
  sha256 "e2231e02f94b227a20d208d1f67f2ceb9230733ae12a25a8e6636d568d1075ca"

  url "https://github.com/SnackStudio/bento-releases/releases/download/v#{version}/Bento-#{version}.dmg"
  name "Bento"
  desc "One library of skills, rules and tools for AI coding apps"
  homepage "https://bento.snackstud.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Bento.app"
  binary "#{appdir}/Bento.app/Contents/Helpers/bento"

  uninstall quit: "io.snackstud.bento"

  # ~/Library/Application Support/Bento is left alone: it holds the only backups of files
  # Bento moved aside, and the plugin folders the coding apps may still point to.
  zap trash: [
    "~/Library/Caches/Bento",
    "~/Library/Caches/io.snackstud.bento",
    "~/Library/HTTPStorages/io.snackstud.bento",
    "~/Library/Logs/Bento",
    "~/Library/Preferences/io.snackstud.bento.plist",
  ]

  caveats <<~EOS
    Before you uninstall Bento, take its links and entries out of your coding apps:
      bento uninstall
    It shows what would change; add --yes to do it. Your store and backups stay.
  EOS
end
