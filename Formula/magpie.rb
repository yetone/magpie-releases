class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7825/magpie-cli-darwin-arm64"
      sha256 "d3357c34888e310b583a84802e5a799500397b367b39f28a1158f10f0c39ea26"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7825/magpie-cli-darwin-amd64"
      sha256 "9e19c0b54a1eebf737641591c8c76990eede36eb98342810dfe20f485625b3a5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7825/magpie-cli-linux-arm64"
      sha256 "a74af8d026b5398338a76160859f6f79b8728d0660c0017a29713b1476604fce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7825/magpie-cli-linux-amd64"
      sha256 "1e54a8197cb35a5dc18c4e9149104d556a43b2b25745d8c0d9c7ac354b8a6675"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
