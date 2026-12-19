class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6781/magpie-cli-darwin-arm64"
      sha256 "3926eb9694088c2508dd1d60f632d6bf0993f9deff6cdf2238925c2d84f32a34"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6781/magpie-cli-darwin-amd64"
      sha256 "eb67f126b23e25cfcfd7ce578781ecbdee9ff8a73dc7a2a2fd74c2081d9de99a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6781/magpie-cli-linux-arm64"
      sha256 "cca72723aac36efa8df17410276a8159b15a40a25ee924a4535167a57bcd89d1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6781/magpie-cli-linux-amd64"
      sha256 "d87ac70d292fbb16068afd3f0796f3de17ba56b4a61401b827652ccca769cf40"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
