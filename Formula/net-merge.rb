class NetMerge < Formula
  desc "Use all your network adapters at once (Wi-Fi, Ethernet, phone tethers)"
  homepage "https://github.com/net-merge/net-merge"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  # One universal macOS build serves both Apple Silicon and Intel.
  on_macos do
    on_arm do
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.2/net-merge-0.4.2-macos-universal.tar.gz"
      sha256 "674312721f1d860ad96a845c5fb53d94996be83b2dd2b0060b92313513866265"
    end
    on_intel do
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.2/net-merge-0.4.2-macos-universal.tar.gz"
      sha256 "674312721f1d860ad96a845c5fb53d94996be83b2dd2b0060b92313513866265"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.2/net-merge-0.4.2-linux-aarch64.tar.gz"
      sha256 "46ae8775a192fcab046e540e18050b7976a05c3fb4834d1d5cbd7bd875af6fd2"
    end
    on_intel do
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.2/net-merge-0.4.2-linux-x86_64.tar.gz"
      sha256 "6db7aa15d85a7ee7fb4eb26d55f6e19a22c61843cd31f18770736291016bd162"
    end
  end

  def install
    bin.install "net-merge"
  end

  def caveats
    if OS.mac?
      <<~EOS
        net-merge needs root to create its virtual adapter. Run this once, and again after each
        `brew upgrade net-merge`, so the tray can start without a password:
          sudo #{opt_bin}/net-merge install
        Then start it with `net-merge tray`. Android phones need the TetherKit app:
          https://github.com/net-merge/net-merge#add-a-second-connection
      EOS
    else
      <<~EOS
        net-merge needs network rights. Give them once, and again after each `brew upgrade net-merge`:
          sudo setcap cap_net_admin,cap_net_raw+ep "$(readlink -f #{opt_bin}/net-merge)"
        Then start it with `net-merge tray`.
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/net-merge version")
  end
end
