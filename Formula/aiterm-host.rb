# 這個檔案由 scripts/bump_homebrew_formula.py 產生，不要手改。
class AitermHost < Formula
  desc "Headless host that shares a shell to AITerm for AI-driven remote control"
  homepage "https://github.com/jamesju9999/AITERM"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.2.2/aiterm-host-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "4a7e813cfec51a803a09935fcc337b73ff37a60c1f91d382aa3f7ae952a25050"
    end
    on_intel do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.2.2/aiterm-host-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "e52e3538b79d277b85ad690b61fbf0ba7235d0d1181bc589e22b57f275d58af8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.2.2/aiterm-host-0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "24ce0cc619614d1357ddbe206376ff34744680469adcc9c3b52fceaba80f05e4"
    end
    on_intel do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.2.2/aiterm-host-0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "69f66c0b7fd9b91f6510d3f34c75ce44346e6920283533fa5f2848ad07ae3164"
    end
  end

  def install
    bin.install "aiterm-host"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aiterm-host --version")
  end
end
