class Wf < Formula
  desc "WaveFunc Radio terminal UI — decentralized internet radio on Nostr"
  homepage "https://wavefunc.live"
  version "0.2.5"
  license "MIT"

  depends_on "mpv"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.5/wf_0.2.5_darwin_arm64.tar.gz"
      sha256 "7fd156401a6713ec1b81c7f5ab134096d126fa6ed8134849f64f9963a6dfaf90"
    else
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.5/wf_0.2.5_darwin_amd64.tar.gz"
      sha256 "0a5b273fcbf915ea0e72345f3a34671da84d43fac9ce05e361e73a82829050a3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.5/wf_0.2.5_linux_arm64.tar.gz"
      sha256 "7d5ee20ad5426005c8aa82e7d0921ac0ff020b8008c4c9ab21d8fee1ebb0ad7f"
    else
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.5/wf_0.2.5_linux_amd64.tar.gz"
      sha256 "0f62a6c5c6f74fc9ee487af850d1c18762a853f7d369c7fe2fd4e995a6b9bedb"
    end
  end

  def install
    bin.install "wf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wf --version")
  end
end
