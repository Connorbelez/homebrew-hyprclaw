class Hyprclaw < Formula
  desc "Computer use for AI agents: see and drive the apps on your desktop"
  homepage "https://github.com/Connorbelez/homebrew-hyprclaw"
  version "0.1.0"
  license all_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/Connorbelez/homebrew-hyprclaw/releases/download/v0.1.0/hyprclaw-0.1.0-macos-universal.tar.gz"
      sha256 "c107df16eb421e43822da343a15a8e53fd7286f0ffe55a30eea65c5f0dc5dbad"
    end
    on_intel do
      url "https://github.com/Connorbelez/homebrew-hyprclaw/releases/download/v0.1.0/hyprclaw-0.1.0-macos-universal.tar.gz"
      sha256 "c107df16eb421e43822da343a15a8e53fd7286f0ffe55a30eea65c5f0dc5dbad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Connorbelez/homebrew-hyprclaw/releases/download/v0.1.0/hyprclaw-0.1.0-linux-x86_64.tar.gz"
      sha256 "d938840bc781c24323e0960a7dfb8b36f26863a5935f83d8ad42c5067fc0d722"
    end
    on_arm do
      url "https://github.com/Connorbelez/homebrew-hyprclaw/releases/download/v0.1.0/hyprclaw-0.1.0-linux-aarch64.tar.gz"
      sha256 "b9965862e91706737a421f2fbda41a840450fd81e003ef904afec1019fba081d"
    end
  end

  def install
    bin.install Dir["hyprclaw*"]
  end

  def caveats
    <<~EOS
      To add hyprclaw to Claude Code, Codex and Claude Desktop, run:
        hyprclaw init
    EOS
  end

  test do
    assert_match "hyprclaw #{version}", shell_output("#{bin}/hyprclaw --version")
  end
end
