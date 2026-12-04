class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5631/magpie-cli-darwin-arm64"
      sha256 "a493e4fbdc7bc103d4f060015cf9ea86b8220d02252256d5b1f7ae603679e163"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5631/magpie-cli-darwin-amd64"
      sha256 "16013176d35a685e8cbc3da43f69472ced2980b6f72c4655d8dee02a50df0bae"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5631/magpie-cli-linux-arm64"
      sha256 "91817befd167264d78503216d7f54424ed65f18b026833cf51192b236c860ef7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5631/magpie-cli-linux-amd64"
      sha256 "bc6c172b3935e463136b3365773da2b8ef71cf5bb72b8cf59350acfee1f0401e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
