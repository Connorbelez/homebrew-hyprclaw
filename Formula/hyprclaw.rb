class Hyprclaw < Formula
  desc "Computer use for AI agents: see and drive the apps on your desktop"
  homepage "https://github.com/Connorbelez/homebrew-hyprclaw"
  version "0.2.0"
  license all_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/Connorbelez/homebrew-hyprclaw/releases/download/v0.2.0/hyprclaw-0.2.0-macos-universal.tar.gz"
      sha256 "081812e9842e339ff66082b3640cc98b27e36ac66cd195622a4082bfc1f853e7"
    end
    on_intel do
      url "https://github.com/Connorbelez/homebrew-hyprclaw/releases/download/v0.2.0/hyprclaw-0.2.0-macos-universal.tar.gz"
      sha256 "081812e9842e339ff66082b3640cc98b27e36ac66cd195622a4082bfc1f853e7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Connorbelez/homebrew-hyprclaw/releases/download/v0.2.0/hyprclaw-0.2.0-linux-x86_64.tar.gz"
      sha256 "0104e52770a9969be4dc775610dd33c6cf30755aa045b2af4673ab9b61e6eeed"
    end
    on_arm do
      url "https://github.com/Connorbelez/homebrew-hyprclaw/releases/download/v0.2.0/hyprclaw-0.2.0-linux-aarch64.tar.gz"
      sha256 "f429fb109aee4f2ffd73457df1f243c5d5bb3b7933c96a4f0e7059bd34d97080"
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
