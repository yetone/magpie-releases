class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6514/magpie-cli-darwin-arm64"
      sha256 "44216413d3dd732662cd96dc65ea34bed0b2a3071b995b473cff22a7440134f9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6514/magpie-cli-darwin-amd64"
      sha256 "1ffeffc1eb64f74809e3030cfd895367fc8b0cf483f00604a410a126194474bc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6514/magpie-cli-linux-arm64"
      sha256 "5adc7a34df63df261946e2239afc1fdbc82f93b98d26ae1c51d64a1510533364"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6514/magpie-cli-linux-amd64"
      sha256 "00be2339593c2723ade3c941d932cdf793f5454670d0ea1f6b242b483fd31806"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
