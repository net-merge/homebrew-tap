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
      url "https://github.com/net-merge/net-merge/releases/download/v0.3.7/net-merge-0.3.7-macos-universal.tar.gz"
      sha256 "094498da661c163677d932f40a109605314db47fba7a18fa71fc3d63ca600c40"
    end
    on_intel do
      url "https://github.com/net-merge/net-merge/releases/download/v0.3.7/net-merge-0.3.7-macos-universal.tar.gz"
      sha256 "094498da661c163677d932f40a109605314db47fba7a18fa71fc3d63ca600c40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/net-merge/net-merge/releases/download/v0.3.7/net-merge-0.3.7-linux-aarch64.tar.gz"
      sha256 "b0dafa703b5dceec7f8daf935cbfad849f085701ffcc9dfa2ae67a60744b5796"
    end
    on_intel do
      url "https://github.com/net-merge/net-merge/releases/download/v0.3.7/net-merge-0.3.7-linux-x86_64.tar.gz"
      sha256 "4bba086500c6f931ce94358833ce05b14abcb5d1af76698827aee963e12d1a86"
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
