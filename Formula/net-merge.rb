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
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.0/net-merge-0.4.0-macos-universal.tar.gz"
      sha256 "8e8a15daee7d40441d026d6e80e8689e1a2b53f86b5019d79d9a41eb39ae3fb5"
    end
    on_intel do
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.0/net-merge-0.4.0-macos-universal.tar.gz"
      sha256 "8e8a15daee7d40441d026d6e80e8689e1a2b53f86b5019d79d9a41eb39ae3fb5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.0/net-merge-0.4.0-linux-aarch64.tar.gz"
      sha256 "6d00bfb9d3a9fe5fe44058b7f54a9f6dbd9acced9dc08857fa59620b1c1801a4"
    end
    on_intel do
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.0/net-merge-0.4.0-linux-x86_64.tar.gz"
      sha256 "623cdd69ad629a774f46095233a2e69115e9a4db4563053db15f92293c080dfb"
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
