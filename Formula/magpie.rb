class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5309/magpie-cli-darwin-arm64"
      sha256 "39171a76a61e20beb3091fff2d3ceb366e65b85ed185ede00da267f3886d2a70"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5309/magpie-cli-darwin-amd64"
      sha256 "b84437a54de4ed00b6cc7e8274e9972922af71e402ba1dd55fc5136aeaf37273"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5309/magpie-cli-linux-arm64"
      sha256 "7643e842d10180cd987d1b6e42057b230bbfe3d6293f19f401ec8f5c621a00ee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5309/magpie-cli-linux-amd64"
      sha256 "90ec19eaa3dab3b2bfe11aed95e248214dc036976f2a77a3d599a3590f03c22a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
