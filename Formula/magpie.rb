class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7551/magpie-cli-darwin-arm64"
      sha256 "d28bf2b90bd00d038146127d131130b98f889861127bceb8f02c917dad2550cd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7551/magpie-cli-darwin-amd64"
      sha256 "54a85af04e5bcd0955243d9066d7b122c90b074f9dcd5aff40a7bcd317e80a9d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7551/magpie-cli-linux-arm64"
      sha256 "e2db7c7a7a0c82085af892131520706c9f28b7f0404c0653211b12be65e3600c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7551/magpie-cli-linux-amd64"
      sha256 "242308e33e1e981a829ea1d739d6dd345ee069ecc45b2d379e1db9030d432e20"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
