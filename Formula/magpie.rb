class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5791/magpie-cli-darwin-arm64"
      sha256 "3291f342dedb122e754446b102fa694fc205abb28b549ea257e2898b413d4043"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5791/magpie-cli-darwin-amd64"
      sha256 "8a42cf30bdbb611cc908d3653b11a45f45c06a2d83a95d2f328bc835da3a1d31"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5791/magpie-cli-linux-arm64"
      sha256 "b4bf3971792f8c04c01c2213bfc1e3b5178cc66f7a75f66b493b9cf12812ef37"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5791/magpie-cli-linux-amd64"
      sha256 "69a71a7e424a8369d7085babd793088b1bd03f0d1b95b371a21fdaba06398255"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
