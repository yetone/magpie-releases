class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7953/magpie-cli-darwin-arm64"
      sha256 "36bb1695fb054d493ac3dd2d035245b9a92373de1625a4ff2392c1b3a110ef18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7953/magpie-cli-darwin-amd64"
      sha256 "309dd088c41ab5ae67a7011e85ed810e8bfaf5b1db87c27fd4c0586943791c19"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7953/magpie-cli-linux-arm64"
      sha256 "b40f5ceaa262230099351de46f132d724db53b0aaeb4208bf570485cf5b28378"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7953/magpie-cli-linux-amd64"
      sha256 "522584d52738cab57e7916231edbc0b4935c4d77a1f532dab1fdba82b9f7c5d9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
