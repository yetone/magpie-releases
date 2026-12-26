class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7749/magpie-cli-darwin-arm64"
      sha256 "964cc6b1c679ca9fc1d0ce3bf1dcc79c0783faed5343017e20fad63d9c4f3da0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7749/magpie-cli-darwin-amd64"
      sha256 "21d744a72b8bff83ff342518bbe5e2633b0b95de71011dd67a7dddde0f1beb7e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7749/magpie-cli-linux-arm64"
      sha256 "5599315fa37353d7f90bceccbd6c915312cc95b39e0ef46195d888e7a57e6bb0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7749/magpie-cli-linux-amd64"
      sha256 "d3bb778f9b362c6ed91106510ff52d93e420e6552d5f9a08dfbd53fc4fbcc5b5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
