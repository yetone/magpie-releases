class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6508/magpie-cli-darwin-arm64"
      sha256 "2683edab8c5f31c4dccffc9ea8f028dda04c70beddb5c9a6c35975e04269a474"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6508/magpie-cli-darwin-amd64"
      sha256 "fc70cbde123b1a8396786d99a22e9775ebf8ac16f0014a9572b0b9e1d96c435c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6508/magpie-cli-linux-arm64"
      sha256 "419a5f2fd05836a54b2c8ab016abed30c5aad18add4486de78838e9c4ed4448d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6508/magpie-cli-linux-amd64"
      sha256 "e8faf62f933bf5ce23ca0e50e657560a5f1d981c737195ab50619b3ed67d9b80"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
