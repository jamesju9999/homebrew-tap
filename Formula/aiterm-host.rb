# 這個檔案由 scripts/bump_homebrew_formula.py 產生，不要手改。
class AitermHost < Formula
  desc "Headless host that shares a shell to AITerm for AI-driven remote control"
  homepage "https://github.com/jamesju9999/AITERM"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.2.3/aiterm-host-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "13db77483d0249995cab3fac31d93e4c7c4557e1985e4d9932a4d00a27e9d75c"
    end
    on_intel do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.2.3/aiterm-host-0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "bb0512c22db41e204a87e01de9a69477b9dd4297527ebf9420998d75c580d052"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.2.3/aiterm-host-0.2.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6daaed108b7c5a783667f0e17085de4686602d97c47876708822f5b17be09437"
    end
    on_intel do
      url "https://github.com/jamesju9999/AITERM/releases/download/host-v0.2.3/aiterm-host-0.2.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4ed056fb879329d10baf748bde25cf95d8dad5d1875259f4cb62e7ff28737675"
    end
  end

  def install
    bin.install "aiterm-host"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aiterm-host --version")
  end
end
