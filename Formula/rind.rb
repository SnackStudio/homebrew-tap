# Homebrew FORMULA for Rind, the Peel engine's command-line tool and library.
#
# This is a formula (`class Rind < Formula`), not a cask. It is NOT the `peel` cask
# (packaging/homebrew/peel.rb.template), which installs the Peel macOS app from a .pkg:
#
#   brew install snackstudio/tap/rind          # this file: the `peel` CLI + libpeel + peel.h
#   brew install --cask snackstudio/tap/peel   # the Peel app
#
# Both put a `peel` on the machine (the app's is inside Peel.app), so install whichever you need.
#
# STAGED TEMPLATE. The @...@ placeholders are filled at release time from the tarballs and
# .sha256 files produced by .github/workflows/release.yml (see docs/rind-install.md). After
# filling, this file lives in the tap as Formula/rind.rb. `ruby -c` is valid on the template as is.
#
#   1.5.0            e.g. 1.3.2
#   SnackStudio/peel-releases      SnackStudio/peel-releases
#   9c9ab86aa970c69f371e3acf589e91767b81b19d7c4bace562aa7761c04c046c       sha256 of rind-1.5.0-universal-apple-darwin.tar.gz
#   60d04105b9aa3192f4a17cae1dcdf33b54fb0e59332f4049dd1283033e376cfe   sha256 of rind-1.5.0-x86_64-unknown-linux-gnu.tar.gz
#   1ee15b1dedcc1d0624447c62338adc70d6b64cf07b36e4b5a9792822a3f95181   sha256 of rind-1.5.0-aarch64-unknown-linux-gnu.tar.gz
class Rind < Formula
  desc "Peel's archive engine: the peel command-line tool and libpeel"
  homepage "https://filesunwrapped.com/developers"
  version "1.5.0"
  license :cannot_represent

  # Release tags on the public releases repo are rind-v<version>; the app uses v<version>.
  base = "https://github.com/SnackStudio/peel-releases/releases/download/rind-v#{version}"

  on_macos do
    # One universal (arm64 + x86_64) tarball.
    url "#{base}/rind-#{version}-universal-apple-darwin.tar.gz"
    sha256 "9c9ab86aa970c69f371e3acf589e91767b81b19d7c4bace562aa7761c04c046c"
  end

  on_linux do
    on_intel do
      url "#{base}/rind-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "60d04105b9aa3192f4a17cae1dcdf33b54fb0e59332f4049dd1283033e376cfe"
    end
    on_arm do
      url "#{base}/rind-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1ee15b1dedcc1d0624447c62338adc70d6b64cf07b36e4b5a9792822a3f95181"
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
