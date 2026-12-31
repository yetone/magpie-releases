class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8109/magpie-cli-darwin-arm64"
      sha256 "5b1c9b143e3ef4c9195c6383bd4788815f1a726f3197d7f3a705cbe61c57d98c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8109/magpie-cli-darwin-amd64"
      sha256 "c56be7ef0da75790feb92c4499745a7036babf08f4d43f13fb5df7ff23075558"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8109/magpie-cli-linux-arm64"
      sha256 "b2db91966f170de31d7fccb898789c12b7c0f3008957ecbbda2d3e861c0471dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8109/magpie-cli-linux-amd64"
      sha256 "bab7ec8837fcd752c7c9edd7ae6d5bc214959259398ac7acfb83506f4eb50508"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
