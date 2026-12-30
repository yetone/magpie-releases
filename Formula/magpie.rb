class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8040/magpie-cli-darwin-arm64"
      sha256 "9298b15f17d849b254a5ee4b07563ece9c811aa4231586a37f8be6f25f948dc7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8040/magpie-cli-darwin-amd64"
      sha256 "c03fd7dbfc917b74b13937d78954660c4eeacb0791dec579b2e03dcb6932d099"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8040/magpie-cli-linux-arm64"
      sha256 "3f51bddd909fabe2a88a2d0e1ad8f541ef49d7c90b699c2860499e9da6ab817d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8040/magpie-cli-linux-amd64"
      sha256 "b33a396180be04d220603909bff7adc126555b10e2d05163ae3dd8248197b127"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
