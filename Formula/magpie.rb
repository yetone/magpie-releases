class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7099/magpie-cli-darwin-arm64"
      sha256 "90b876322fba7d4eb052d725d635ce089af3fec0fc64845661f8dbf7fe8a6fbb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7099/magpie-cli-darwin-amd64"
      sha256 "b09754b8ec3f06651a496f8d46a066462645e55652358b1fc8b6a19ff0f695a8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7099/magpie-cli-linux-arm64"
      sha256 "3680909ff590e10e438a6924058b78d2e917a74f42b67815d3bb6ab2068dcebd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7099/magpie-cli-linux-amd64"
      sha256 "6b8f0aaeb9f64613df57ceeed6741eeb53f49d63e535a079a8390ffb9719cffb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
