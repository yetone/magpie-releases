class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8075/magpie-cli-darwin-arm64"
      sha256 "172fbdab92473f19734eb8b1184993b67fecb7b694df3d40a826a01af85be01d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8075/magpie-cli-darwin-amd64"
      sha256 "c28fe63e40c21cda368db99268fcaa1c046951cae960a41aacec73406e56e4fd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8075/magpie-cli-linux-arm64"
      sha256 "928fdfa937e77284b5bddb644e430b4318d528adc257126b1149a520c5a397c7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8075/magpie-cli-linux-amd64"
      sha256 "20f0abf5038e2cfac1d8bec0d060d2cfffed0a635e7105f3da042b9ee3954567"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
