# 這個檔案由 scripts/bump_homebrew_formula.py 產生，不要手改。
class AitermHost < Formula
  desc "Headless host that shares a shell to AITerm for AI-driven remote control"
  homepage "https://github.com/jamesju9999/AITERM"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.2.1/aiterm-host-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "84c7a652d2d5976993b17ac136193d41988a6b5c57ed80eba17511b107cabe82"
    end
    on_intel do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.2.1/aiterm-host-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "280b66df7b9094b5edd41cdd64ade3f3e5958b9bf8d02c94b58678d183eabb19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.2.1/aiterm-host-0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "48ac2e7c217d6b64c641154236209acffbac491aea2c7932abf4f1cf2bf54dd0"
    end
    on_intel do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.2.1/aiterm-host-0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "22e2473e857f9af431fe7065a4393bccecf54a5d0d54bc5c4e1bec0396d6c8b7"
    end
  end

  def install
    bin.install "aiterm-host"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aiterm-host --version")
  end
end
