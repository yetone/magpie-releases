class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6544/magpie-cli-darwin-arm64"
      sha256 "2db183b73f3ef86d831b6fc3f57237c8b7e88f85f5fa70e0c4e96d20866e8a3b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6544/magpie-cli-darwin-amd64"
      sha256 "5352e1d60a3382238984b80921f82e160bfa928d67e08ec2a9039ebd064528da"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6544/magpie-cli-linux-arm64"
      sha256 "f0285d4375ce85177268c894957e5bf11b9c87384eaf88a4cb57b992211b2161"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6544/magpie-cli-linux-amd64"
      sha256 "861a8d6d8311738dd530a90b4e18ad6fc7f50dc16d9ff6838655977cf3e825e9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
