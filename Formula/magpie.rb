class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5979/magpie-cli-darwin-arm64"
      sha256 "cf4dd71807a05d4912f7243e0be005a29e4a12191fd661d8388e2a3f0b379998"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5979/magpie-cli-darwin-amd64"
      sha256 "21cb437595a2952afe61f7cb3d5db77596c0eaa7d4ddd1d70b9e4c2c7dff1bac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5979/magpie-cli-linux-arm64"
      sha256 "274efc482ce57987a6d3e0f021cc57b878fe4ed9bd1977558e39b77f11d9c927"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5979/magpie-cli-linux-amd64"
      sha256 "7e4ee88131df8d9eae640da9ee120b2e3672c8e0ada2b855d501b2ef5015c8ce"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
