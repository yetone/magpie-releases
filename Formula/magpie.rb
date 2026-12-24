class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7367/magpie-cli-darwin-arm64"
      sha256 "6fa55f2e2726400891ec21c2c5831b1148afd01c95c2294cda408e88f25f4a1d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7367/magpie-cli-darwin-amd64"
      sha256 "01a5bcb9df926f2e8d22b208b9e891a92800363b6a2ece52bb433ba8e97301f2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7367/magpie-cli-linux-arm64"
      sha256 "2a1c3ea5510f996966d1feb1454b010eb1df72d14a0019b883e2c1c2ee48dc4e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7367/magpie-cli-linux-amd64"
      sha256 "964f465c7986d3edde33b71135ccc7a36be877dcc7395f7d52cf99f0d288282f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
