# Homebrew FORMULA for Rind, the Peel engine's command-line tool and library.
#
# This is a formula (`class Rind < Formula`), not a cask. It is not the `peel` cask,
# which installs the Peel macOS app from a .pkg:
#
#   brew install snackstudio/tap/rind          # this file: the `peel` CLI + libpeel + peel.h
#   brew install --cask snackstudio/tap/peel   # the Peel app
#
# Both put a `peel` on the machine (the app's is inside Peel.app), so install whichever you need.
class Rind < Formula
  desc "Peel's archive engine: the peel command-line tool and libpeel"
  homepage "https://filesunwrapped.com/developers"
  version "1.5.1"
  license :cannot_represent

  # Release tags on the public releases repo are rind-v<version>; the app uses v<version>.
  base = "https://github.com/SnackStudio/peel-releases/releases/download/rind-v#{version}"

  on_macos do
    # One universal (arm64 + x86_64) tarball.
    url "#{base}/rind-#{version}-universal-apple-darwin.tar.gz"
    sha256 "a9ea000e7a0244c2feb507a45c893c9c52b631471990f46de2dff33d047d5383"
  end

  on_linux do
    on_intel do
      url "#{base}/rind-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "01a6013719fb74285b5225f697119a2608c189da4fa8572baea91a2f38d22a58"
    end
    on_arm do
      url "#{base}/rind-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5be021289b52743d70432f64cbb323b342b1f94accd73e5c94374e948685d5e9"
    end
  end

  def install
    # The tarball unpacks to one directory; Homebrew enters it, so paths are relative to it.
    bin.install "bin/peel"
    lib.install Dir["lib/libpeel.*"]
    include.install "include/peel.h"
    prefix.install "LICENSE", "THIRD-PARTY-NOTICES", "README"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/peel --version")
    assert_path_exists include/"peel.h"
  end
end
