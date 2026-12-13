class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6418/magpie-cli-darwin-arm64"
      sha256 "e73f9bb85fcf1a5de838d7b44b76ebd5771441f345e73c6abed94fe311a8aca0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6418/magpie-cli-darwin-amd64"
      sha256 "be3cdb3dad39cd99e05d98577b28d76e64dd8b2578f1d1f753294e296ac67495"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6418/magpie-cli-linux-arm64"
      sha256 "1af86d4aaaadc0f43b347533807a7395d863b3cb6d3e0a4546ce22cd12060fc8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6418/magpie-cli-linux-amd64"
      sha256 "8463d562d7b6736f8da3ba22f3cd760af55a6da7b85eab45f9b8594da04a789a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
