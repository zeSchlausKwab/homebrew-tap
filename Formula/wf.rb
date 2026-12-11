class Wf < Formula
  desc "Constructivist terminal UI for WaveFunc Internet Radio on Nostr"
  homepage "https://wavefunc.live"
  version "0.2.9"
  license "MIT"

  depends_on "mpv"

  on_macos do
    on_arm do
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.9/wf_0.2.9_darwin_arm64.tar.gz"
      sha256 "9cc5eb292e28d3a1fcbc88e5e25f21dada8ce5b83074409c177ff4476958ffd2"
    end
    on_intel do
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.9/wf_0.2.9_darwin_amd64.tar.gz"
      sha256 "6f984013c1516b65a473a0a8147b9f9a6f980feceb4b67428482fb4ce8e1a31d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.9/wf_0.2.9_linux_arm64.tar.gz"
      sha256 "0fc06e93ea42107a7ee57ff0be81ce4c713f4941f9c2d407275bc79e7034d3d5"
    end
    on_intel do
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.9/wf_0.2.9_linux_amd64.tar.gz"
      sha256 "1ab576d075d113acaf78e72ed22b13b1b30248a49226dbe6dcfd739d6ef29899"
    end
  end

  def install
    bin.install "wf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wf --version")
  end
end
