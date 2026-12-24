class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7459/magpie-cli-darwin-arm64"
      sha256 "acabc52b070d4b2ed95a3e0376cb15cf7b07d84c006f4df6eda4eb92a33e210e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7459/magpie-cli-darwin-amd64"
      sha256 "d5cf99a4118ee74743e7c02eb061fceb6c20be0da5160e0550daa37d4988f58e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7459/magpie-cli-linux-arm64"
      sha256 "fa4934a2237e8d906e285f8d59e8fb96782729a06d88d10e9a60c2ca71476421"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7459/magpie-cli-linux-amd64"
      sha256 "ffc6c33d81e758294f99116f91b133fd7006abf81129280b769f93739b2bdb24"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
