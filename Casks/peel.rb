cask "peel" do
  version "1.5.1"
  sha256 "4c2468a466816962388ecdd04897b7b4a1299941fa9dcfe742d81b8e3522f433"

  url "https://github.com/SnackStudio/peel-releases/releases/download/v#{version}/Peel-#{version}.pkg"
  name "Peel"
  desc "Open archives like folders: ZIP, RAR, 7z and TAR"
  homepage "https://filesunwrapped.com/"

  livecheck do
    url "https://filesunwrapped.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  # The installer package registers Peel and its extensions for the user
  # (docs/installer.md). Command-line installs don't open Peel afterwards.
  pkg "Peel-#{version}.pkg"

  uninstall quit:    "io.snackstud.peel",
            pkgutil: "io.snackstud.peel.pkg",
            delete:  "/Applications/Peel.app"

  zap trash: [
    "~/Library/Application Support/Peel",
    "~/Library/Caches/Peel",
    "~/Library/HTTPStorages/io.snackstud.peel",
    "~/Library/Logs/Peel",
    "~/Library/Preferences/io.snackstud.peel.plist",
    "~/Library/Services/Peel & Reveal.workflow",
    "~/Library/Services/Peel Here.app",
    "~/Library/Services/Peel to….workflow",
    "~/Library/Services/peel-here.sh",
    "~/Library/Services/Peel.workflow",
  ]
end
