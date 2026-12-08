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
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.3/net-merge-0.4.3-macos-universal.tar.gz"
      sha256 "09960320c588ac8c4fd438b03ea7421c7d270063676c893198884d51e374c3c6"
    end
    on_intel do
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.3/net-merge-0.4.3-macos-universal.tar.gz"
      sha256 "09960320c588ac8c4fd438b03ea7421c7d270063676c893198884d51e374c3c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.3/net-merge-0.4.3-linux-aarch64.tar.gz"
      sha256 "1ed34689ee4b8f62b7d759b54362c59a692d4819734d0a2b365926de82bf051c"
    end
    on_intel do
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.3/net-merge-0.4.3-linux-x86_64.tar.gz"
      sha256 "a21a9b24abc2251881871f50f4fe62423ff03be65fae31142f58050a22d7312f"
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
