class Wf < Formula
  desc "WaveFunc Radio terminal UI — decentralized internet radio on Nostr"
  homepage "https://wavefunc.live"
  version "0.2.6"
  license "MIT"

  depends_on "mpv"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.6/wf_0.2.6_darwin_arm64.tar.gz"
      sha256 "a33f179541efa591a008b0c1c70dbe557561879dce62238a41855a2b93251b51"
    else
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.6/wf_0.2.6_darwin_amd64.tar.gz"
      sha256 "d99d32b9ab92421df68e0e4419155cff5a0f7eb121ed8ec73379ee9f1728e658"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.6/wf_0.2.6_linux_arm64.tar.gz"
      sha256 "c6407cb941697888ab89c59bd651d7333db0a8611bced5cfff1913f2bf2d5380"
    else
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.6/wf_0.2.6_linux_amd64.tar.gz"
      sha256 "2a0260ec9615ced19cc1e8fc363fdd44eac28a6c58f195d900a72fbecfc623b9"
    end
  end

  def install
    bin.install "wf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wf --version")
  end
end
