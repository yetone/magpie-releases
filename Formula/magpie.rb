class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7948/magpie-cli-darwin-arm64"
      sha256 "91d8f41053ee6eeb77c50c2626b88a864aade96b873d01d0ddc7baf215f9c2f2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7948/magpie-cli-darwin-amd64"
      sha256 "d0231b745c27d3892b917b0004e290f9c768f283eaca36431b2d1746ae664010"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7948/magpie-cli-linux-arm64"
      sha256 "2e9a6c787f5c8b3b3d1677b55a48375863d84f6b1872f64163b7dc5c24464725"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7948/magpie-cli-linux-amd64"
      sha256 "d7bae6dc296776faee4c93f0e2fe357e411335c673e22f6c949cbd1ac7de6fde"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
