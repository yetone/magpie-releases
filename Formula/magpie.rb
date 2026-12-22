class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7057/magpie-cli-darwin-arm64"
      sha256 "ddcfbb11370b86d1ebab9ff7709142ddbd916fe8d83eb34bc0eb84b8236c6e18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7057/magpie-cli-darwin-amd64"
      sha256 "367cd08a2745023744789569e9a8c63a98f4bcab0165ea8af603ea07ceddd7ac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7057/magpie-cli-linux-arm64"
      sha256 "fc610c8269a9731b140badcfab2eb84da514d37ea49b1f235dd3ae798b1cbbfc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7057/magpie-cli-linux-amd64"
      sha256 "5343b52f545bc62f3e5b2aaf23a5fa70180299cc1107c505f893e7e3fa590654"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
