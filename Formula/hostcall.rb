class Hostcall < Formula
  desc "Private peer-to-peer video calls, hosted from your own computer"
  homepage "https://github.com/tsvillain/p2p-video-call"
  version "1.0.1"
  license "MIT"

  depends_on "cloudflared"

  on_macos do
    on_arm do
      url "https://github.com/tsvillain/p2p-video-call/releases/download/v1.0.1/hostcall_darwin_arm64.tar.gz"
      sha256 "3e38af2c3613d9cc4e100c6b7719a58f9a25f322002e6c3b13646a7316db443f"
    end
    on_intel do
      url "https://github.com/tsvillain/p2p-video-call/releases/download/v1.0.1/hostcall_darwin_amd64.tar.gz"
      sha256 "58a69ea357eb254c581b78d1c9f9696633a42c6d79dc9a0ba13cb652ae010f45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tsvillain/p2p-video-call/releases/download/v1.0.1/hostcall_linux_arm64.tar.gz"
      sha256 "62d07acd6d029fa5a5077f5e13fa396c29148b70ca68c2d554ac1188d365438f"
    end
    on_intel do
      url "https://github.com/tsvillain/p2p-video-call/releases/download/v1.0.1/hostcall_linux_amd64.tar.gz"
      sha256 "9b00946dd3c2dde05ff544a232a154dd98d3b9e30052bb6f6e82877050d27992"
    end
  end

  def install
    bin.install "hostcall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hostcall -version")
  end
end
