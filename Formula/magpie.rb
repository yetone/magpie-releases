class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7395/magpie-cli-darwin-arm64"
      sha256 "d5cecade8322fa4c62096993092195b7a83c76459f8a7037353e6863d76fd1b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7395/magpie-cli-darwin-amd64"
      sha256 "180fb06b0e6e4e332a5330fbcfecbdc8ea2e3741d3e94644b62904caf52b2f87"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7395/magpie-cli-linux-arm64"
      sha256 "e54ee0afb64afcc4cf7b6da50079d027b8077c36c1a2d32ace624b1f4eb47776"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7395/magpie-cli-linux-amd64"
      sha256 "ffd5933f832a22417c2553a5f94863709eb4b9f76d5ddc0eaa7d29a158e22cd2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
