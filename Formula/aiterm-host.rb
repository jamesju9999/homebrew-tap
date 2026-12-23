# 這個檔案由 scripts/bump_homebrew_formula.py 產生，不要手改。
class AitermHost < Formula
  desc "Headless host that shares a shell to AITerm for AI-driven remote control"
  homepage "https://github.com/jamesju9999/AITERM"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.4.0/aiterm-host-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "de42c7415a145b9d4b56e6650ef74c86f8ca2729ff0c7765286f3f6935ab1db6"
    end
    on_intel do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.4.0/aiterm-host-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "a1b1a3025730328c96fbcd627c80af46932921e61ea8410b4f8326c0c15e2954"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.4.0/aiterm-host-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cdfa9bb961d11facfdb0a6c5eac865a61aec015d3603ea1006c9915a8a215630"
    end
    on_intel do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.4.0/aiterm-host-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "547f0cef7b1e1d93497e65cd022d50a621138e809bb12f3a6c1db6845ea727c6"
    end
  end

  def install
    bin.install "aiterm-host"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aiterm-host --version")
  end
end
