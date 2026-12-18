class PistachioCli < Formula
  desc "Run commands with secrets from the Pistachio app and your keychain"
  homepage "https://secretsinashell.com/"
  url "https://github.com/SnackStudio/pistachio/releases/download/v0.7.1/pistachio-cli-0.7.1.zip"
  sha256 "077a194fd5804ff50bf7c34f126b30669dd66503d73813f497293361b645e66a"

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
