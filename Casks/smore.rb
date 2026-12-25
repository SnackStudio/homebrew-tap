# typed: strict
# frozen_string_literal: true

cask "smore" do
  version "0.4.0"
  sha256 "9777da5f7cf7bafec4a487b42ed2fcfd073abd3f3f4afe8a1f900ec262a83ffe"

  url "https://github.com/SnackStudio/bento-releases/releases/download/v#{version}/Bento-#{version}.dmg"
  name "S’more"
  desc "One library of skills, rules and tools for AI coding apps"
  homepage "https://bento.snackstud.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "S'more.app"
  binary "#{appdir}/S'more.app/Contents/Helpers/smore"
  binary "#{appdir}/S'more.app/Contents/Helpers/bento"

  uninstall quit: "io.snackstud.bento"

  # ~/Library/Application Support/S'more is left alone: it holds the only backups of files
  # S’more moved aside, and the plugin folders the coding apps may still point to.
  zap trash: [
    "~/Library/Caches/Bento",
    "~/Library/Caches/io.snackstud.bento",
    "~/Library/Caches/S'more",
    "~/Library/HTTPStorages/io.snackstud.bento",
    "~/Library/Logs/Bento",
    "~/Library/Logs/S'more",
    "~/Library/Preferences/io.snackstud.bento.plist",
  ]

  caveats <<~EOS
    Before you uninstall S’more, take its links and entries out of your coding apps:
      smore uninstall
    It shows what would change; add --yes to do it. Your store and backups stay.
  EOS
end
