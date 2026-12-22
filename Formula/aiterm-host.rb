# 這個檔案由 scripts/bump_homebrew_formula.py 產生，不要手改。
class AitermHost < Formula
  desc "Headless host that shares a shell to AITerm for AI-driven remote control"
  homepage "https://github.com/jamesju9999/AITERM"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.3.0/aiterm-host-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "cb129f9dc8fe6ceafc4516f1046c73ec038b9af7bddae8238f5158ea34658fe0"
    end
    on_intel do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.3.0/aiterm-host-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "ccac7d9ff50827dc4712dfea2a566dc5a8b16435cdcd99d4d58fd4c05e3f8341"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.3.0/aiterm-host-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "15dc994dbf50ece93afddbb3dd356d511bce9ded328410ebdc00adbf34a2f797"
    end
    on_intel do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.3.0/aiterm-host-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "81427d6ced807136a0a8a9cf69e17c32e574f7ce737de866751fcf19fd244dcb"
    end
  end

  def install
    bin.install "aiterm-host"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aiterm-host --version")
  end
end
