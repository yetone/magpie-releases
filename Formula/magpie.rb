class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6292/magpie-cli-darwin-arm64"
      sha256 "ab6343622612e06e3a1283246b58411b85896cf46fba793fa5dfb4f522b73f98"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6292/magpie-cli-darwin-amd64"
      sha256 "ded86cb0baec72145de740cb9619e94aeee35effee3fe8ba72659fefe1180aeb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6292/magpie-cli-linux-arm64"
      sha256 "45caf423b209a67bb0ddf8d994801df22ca8c66648ca99cc3e1a395d7ac003d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6292/magpie-cli-linux-amd64"
      sha256 "5b76b7a4326d901ceedc5be8b496e61397f996232fb4715e51e99d3cd224b11f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
