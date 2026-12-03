class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5505/magpie-cli-darwin-arm64"
      sha256 "f410385ed2ae638830a5b270b203aa30653e20da4111f1eae215a0dbb9fbad57"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5505/magpie-cli-darwin-amd64"
      sha256 "b4d1d7d25a89f11940c8e06acff74483c7c40970dbc854994a4c164b25a28a59"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5505/magpie-cli-linux-arm64"
      sha256 "ce5d42d8b145b4df145fcb47637498f9106eeeba6973daac36c3a9d3b50a2771"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5505/magpie-cli-linux-amd64"
      sha256 "7dc9bcd62076c2bfa7ec6b80033b06fc2d3af1acec33628fd720f745fc0a0c27"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
