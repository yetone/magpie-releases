class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6649/magpie-cli-darwin-arm64"
      sha256 "70ca64bc8731342eafc6550637edeb8e06319b5e8a236277cc86ec383886174b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6649/magpie-cli-darwin-amd64"
      sha256 "51af10f13a2acc166e769b9869e3caa13ee0fa00ff7f7407273aa1bbd4c52b9a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6649/magpie-cli-linux-arm64"
      sha256 "d06c3ffd7286655d8ed933110f2146688fd7e1425a5c5c78313ad58ad44bab03"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6649/magpie-cli-linux-amd64"
      sha256 "1d05e35d3907aed71ce6f0e45cb481db38ade4d1b0b5ae3ac7aae876a973270b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
