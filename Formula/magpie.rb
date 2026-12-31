class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8174/magpie-cli-darwin-arm64"
      sha256 "026056647f5ba4ee1338daa0bab858d4bc591296c1126fc8cc82805ac14f187c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8174/magpie-cli-darwin-amd64"
      sha256 "1b7aef1b864a1afc7cd515a16c3595c41d11a56fb85e32f0db4f03aea1e89621"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8174/magpie-cli-linux-arm64"
      sha256 "927e2a6bbf12038a1bbbadccaf25ad8304c6198e8fcd36decf835883f74c5e1e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8174/magpie-cli-linux-amd64"
      sha256 "f575261da402877a38afb362a35221cdf67459a8a2440c04befc319006dc208d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
