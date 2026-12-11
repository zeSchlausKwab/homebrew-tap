class Wf < Formula
  desc "Terminal UI client for WaveFunc Radio — 40,000+ live stations over Nostr"
  homepage "https://wavefunc.live/apps"
  version "0.2.8"
  license "MIT"

  depends_on "mpv"

  on_macos do
    on_arm do
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.8/wf_0.2.8_darwin_arm64.tar.gz"
      sha256 "dbc5ddc717f05d695dd3fc018ac150ccfc0025df564089268213123fb73ca9bb"
    end
    on_intel do
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.8/wf_0.2.8_darwin_amd64.tar.gz"
      sha256 "b239ffce39fbb4a8d1d2121c2f1482ffcb72b9bd9b5164c93c4662338071c5d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.8/wf_0.2.8_linux_arm64.tar.gz"
      sha256 "c68ffba591c8041718b3e2f32f927494f54cf33a04d12cb15fdd5130783984bb"
    end
    on_intel do
      url "https://github.com/zeSchlausKwab/wavefunc/releases/download/v0.2.8/wf_0.2.8_linux_amd64.tar.gz"
      sha256 "5d226a313f1227cc3f631d468f735b98e2c941da6b6e7d8c06227f4672a120a6"
    end
  end

  def install
    bin.install "wf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wf --version")
  end
end
