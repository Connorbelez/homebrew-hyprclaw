class Hyprclaw < Formula
  desc "Computer use for AI agents: see and drive the apps on your desktop"
  homepage "https://github.com/Connorbelez/homebrew-hyprclaw"
  version "0.3.0"
  license all_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/Connorbelez/homebrew-hyprclaw/releases/download/v0.3.0/hyprclaw-0.3.0-macos-universal.tar.gz"
      sha256 "5878bb7358dc8ffe924c180f8ff7b232990960e1617846af9fa182ecb733a273"
    end
    on_intel do
      url "https://github.com/Connorbelez/homebrew-hyprclaw/releases/download/v0.3.0/hyprclaw-0.3.0-macos-universal.tar.gz"
      sha256 "5878bb7358dc8ffe924c180f8ff7b232990960e1617846af9fa182ecb733a273"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Connorbelez/homebrew-hyprclaw/releases/download/v0.3.0/hyprclaw-0.3.0-linux-x86_64.tar.gz"
      sha256 "f58f84ef17ea7da7f19523d5c5cd9f8c7ec53e3b9ea9ba90801586e7ca279d44"
    end
    on_arm do
      url "https://github.com/Connorbelez/homebrew-hyprclaw/releases/download/v0.3.0/hyprclaw-0.3.0-linux-aarch64.tar.gz"
      sha256 "2f5e06eb402b0a70003a917c69b7b4a72af4d449ee8ad65753f18a9ac872352a"
    end
  end

  def install
    bin.install Dir["hyprclaw*"]
  end

  def caveats
    <<~EOS
      To add hyprclaw to the AI apps on this machine, run:
        hyprclaw init
    EOS
  end

  test do
    assert_match "hyprclaw #{version}", shell_output("#{bin}/hyprclaw --version")
  end
end
