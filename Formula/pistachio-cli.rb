class PistachioCli < Formula
  desc "Run commands with secrets from the Pistachio app and your keychain"
  homepage "https://secretsinashell.com/"
  url "https://github.com/SnackStudio/pistachio/releases/download/v0.8.0/pistachio-cli-0.8.0.zip"
  sha256 "7a6f2f1af55fe8ce3fc728710065628a427ae152e0fbe4323e0834245cf01841"

  depends_on :macos

  conflicts_with cask: "pistachio", because: "the Pistachio cask already installs this tool"

  def install
    bin.install "pistachio"
    bin.install_symlink "pistachio" => "pst"
    bin.install_symlink "pistachio" => "pist"
    bin.install_symlink "pistachio" => "lk"
    bin.install_symlink "pistachio" => "latchkey"
  end

  def caveats
    <<~EOS
      pistachio asks the Pistachio app for every value. Install the app from the Mac App Store and open it once.
    EOS
  end

  test do
    assert_match "Pistachio", shell_output("#{bin}/pst help")
    assert_match "Pistachio", shell_output("#{bin}/pistachio help")
    assert_match "Pistachio", shell_output("#{bin}/lk help")
    assert_match "Pistachio", shell_output("#{bin}/latchkey help")
  end
end
