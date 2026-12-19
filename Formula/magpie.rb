class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6737/magpie-cli-darwin-arm64"
      sha256 "73cd8d911eb82f1422219957ffcf8355e3a0c2df19eb9e0c466a9aeb3857276b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6737/magpie-cli-darwin-amd64"
      sha256 "ecd1d7a7c21898442c75445b12d2a88bc4021530ace9f7f340512f0e07fac942"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6737/magpie-cli-linux-arm64"
      sha256 "52c83daa0b0c48d81c2ca5f26d3f7625809afb102577e78ab725fb8e65ffe1dd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6737/magpie-cli-linux-amd64"
      sha256 "55967893c9cdd753086318a14db4a36eb210b6c0eabb1a954e50840e90294466"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
