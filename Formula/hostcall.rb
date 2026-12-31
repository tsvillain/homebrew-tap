class Hostcall < Formula
  desc "Private peer-to-peer video calls, hosted from your own computer"
  homepage "https://github.com/tsvillain/p2p-video-call"
  version "1.0.0"
  license "MIT"

  depends_on "cloudflared"

  on_macos do
    on_arm do
      url "https://github.com/tsvillain/p2p-video-call/releases/download/v1.0.0/hostcall_darwin_arm64.tar.gz"
      sha256 "ea0274639d1a02328046958f87a4c54ecec88aaca2faafa44d209bceecc2b783"
    end
    on_intel do
      url "https://github.com/tsvillain/p2p-video-call/releases/download/v1.0.0/hostcall_darwin_amd64.tar.gz"
      sha256 "63cdb58b6675e39a30d06a3a83695a10d119bc065257728c5a3ce1b65894b22f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tsvillain/p2p-video-call/releases/download/v1.0.0/hostcall_linux_arm64.tar.gz"
      sha256 "1afe5534a740b6f88f95bcbd77d8cff783c49114eef290f1105a49b8ac2a6b7b"
    end
    on_intel do
      url "https://github.com/tsvillain/p2p-video-call/releases/download/v1.0.0/hostcall_linux_amd64.tar.gz"
      sha256 "496e8f7715d206df1d402e7c73c278ba5de1e190930fb8b1ce05f0e98b29bbee"
    end
  end

  def install
    bin.install "hostcall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hostcall -version")
  end
end
