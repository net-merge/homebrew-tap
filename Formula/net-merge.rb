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
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.5/net-merge-0.4.5-macos-universal.tar.gz"
      sha256 "ba3da80299c2561b0fbc873edfdd7319c721958961a352dfbbd6d3319afe4fdc"
    end
    on_intel do
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.5/net-merge-0.4.5-macos-universal.tar.gz"
      sha256 "ba3da80299c2561b0fbc873edfdd7319c721958961a352dfbbd6d3319afe4fdc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.5/net-merge-0.4.5-linux-aarch64.tar.gz"
      sha256 "b612f5c2c4b242d4ee75952bf42fcba4c49f95126e3ba5037ccf6b3c358582d6"
    end
    on_intel do
      url "https://github.com/net-merge/net-merge/releases/download/v0.4.5/net-merge-0.4.5-linux-x86_64.tar.gz"
      sha256 "d54ce3f7634e64860fab558ecf75344eab7f4c052f99be5197f8b0dc95fb50f1"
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
