class Wf < Formula
  desc "Terminal UI client for WaveFunc Radio — 40,000+ live stations over Nostr"
  homepage "https://wavefunc.live/apps"
  version "0.2.7"
  license "MIT"

  depends_on "mpv"

  on_macos do
    on_arm do
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.7/wf_0.2.7_darwin_arm64.tar.gz"
      sha256 "430ac3e4e1b603fb0c2ce959f04401ae4651c223f944870dbea5b7e967123afe"
    end
    on_intel do
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.7/wf_0.2.7_darwin_amd64.tar.gz"
      sha256 "93cf213dd2f51aa478f9dfa93450bfc53cb8f83fe51a497455b68118214c4c8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.7/wf_0.2.7_linux_arm64.tar.gz"
      sha256 "5b3b2183c25f48e4487060acb9bbaae852a93d344f03c228a46ac7d744f6b8f4"
    end
    on_intel do
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.7/wf_0.2.7_linux_amd64.tar.gz"
      sha256 "8d07dd7cb50c396db93d990701751d651397bbba8397fc93ee031c9efc4e4d09"
    end
  end

  def install
    bin.install "wf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wf --version")
  end
end
