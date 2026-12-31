class Hostcall < Formula
  desc "Private peer-to-peer video calls, hosted from your own computer"
  homepage "https://github.com/tsvillain/p2p-video-call"
  version "1.0.2"
  license "MIT"

  depends_on "cloudflared"

  on_macos do
    on_arm do
      url "https://github.com/tsvillain/p2p-video-call/releases/download/v1.0.2/hostcall_darwin_arm64.tar.gz"
      sha256 "fdb22dd98ff80454d1cbfe840488d1ee0fd0aaa46e477d395f55eac9a09db557"
    end
    on_intel do
      url "https://github.com/tsvillain/p2p-video-call/releases/download/v1.0.2/hostcall_darwin_amd64.tar.gz"
      sha256 "123b578c4598d3094f9e9c91a9383f6040d20bc6773971bab790dca395924d3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tsvillain/p2p-video-call/releases/download/v1.0.2/hostcall_linux_arm64.tar.gz"
      sha256 "4fb331f5639995b3849efe83a7f6309e21cdc2cc67bdc9c106496654463d1c73"
    end
    on_intel do
      url "https://github.com/tsvillain/p2p-video-call/releases/download/v1.0.2/hostcall_linux_amd64.tar.gz"
      sha256 "7b8d9b5cf6acf115b588bb32139c03f96f82fb73fbcdc9ba9259f06a3bc53b34"
    end
  end

  def install
    bin.install "hostcall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hostcall -version")
  end
end
