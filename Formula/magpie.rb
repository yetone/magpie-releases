class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5443/magpie-cli-darwin-arm64"
      sha256 "45510b334f9042c8624fc5b78ae267a59e4479cc083d71253aadcc56619ccf37"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5443/magpie-cli-darwin-amd64"
      sha256 "1950d6f539bda4be8b85389e285f449fd905cef43aeb97b31f117d94405f2404"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5443/magpie-cli-linux-arm64"
      sha256 "82a0baa1688ff59085ee298f585a6f61192aec415fef9fe734d3b31e51395ba4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5443/magpie-cli-linux-amd64"
      sha256 "1ad61482220f8ba5ca480ee8b1bd74607a6f67199a038d6d9bb80ea6b9fb876a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
