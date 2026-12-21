class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6994/magpie-cli-darwin-arm64"
      sha256 "256ff04b1ba0e11b60ebf02c15bc0eb36a54f41339849373f74b6e0631095602"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6994/magpie-cli-darwin-amd64"
      sha256 "d8e816877d583919b062fe7c7af99f58d860ca4aead02540325690c05315519e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6994/magpie-cli-linux-arm64"
      sha256 "d2d33713c6383936a6f82e7add55e713f2a5d9b3bf474092e24272058fd86dda"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6994/magpie-cli-linux-amd64"
      sha256 "94a5d2a03b074f7fab2733ea3c8ad3d71420d782c435feb6be2a8837b910dfcc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
