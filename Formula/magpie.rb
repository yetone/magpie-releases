class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5056/magpie-cli-darwin-arm64"
      sha256 "1bec91b8f73fc1eda10ee49966c59ac62c715fdf047d449e631296546f9e710d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5056/magpie-cli-darwin-amd64"
      sha256 "26cebb75542f4b62373c7d3fc0321d5e935ec938b952cbc4255c7bcc52429063"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5056/magpie-cli-linux-arm64"
      sha256 "ab739d699b4788725174518bcfa40541c272576921bde365e58b6ebbd1c25bb6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5056/magpie-cli-linux-amd64"
      sha256 "c9db7b65d116c6290e8a8514fc1aed7e62b6dd7c5367932534345aa7542bb1e1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
