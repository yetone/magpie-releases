class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8158/magpie-cli-darwin-arm64"
      sha256 "17ef323f8214df1476b2d7dd3da46b3da76b8f795b8268b95887b9e30f1d1e5a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8158/magpie-cli-darwin-amd64"
      sha256 "a315c8dc0f21d973c8979896c8d0d8f48a29b78b7f421812d650d38e28150c10"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8158/magpie-cli-linux-arm64"
      sha256 "a700984f14c74bf1a2a6ae6215d7d2e1db0ed05739697ee9ab85bd13e4f987d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8158/magpie-cli-linux-amd64"
      sha256 "24dd9933125ae7dc70b8690a5536f5a118c445223670191b40399a17d950aa85"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
