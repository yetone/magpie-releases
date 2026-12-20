class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6921/magpie-cli-darwin-arm64"
      sha256 "bf12a67ba3588b0e767244624d3186fe4c88abb1b7ecff3407080110c86b08de"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6921/magpie-cli-darwin-amd64"
      sha256 "d28a770df9cea249adca76af0286e74c419b8f140c0c7f5f1470ae3ac5c25859"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6921/magpie-cli-linux-arm64"
      sha256 "0297cd4bed90de1704d067ae00e0fbe245d860c87714697f616f468b4641aacc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6921/magpie-cli-linux-amd64"
      sha256 "e45001beaab0789e481d78486cd2a2b4645ced960463190fb2c3267c73781a6d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
