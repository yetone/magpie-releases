class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5141/magpie-cli-darwin-arm64"
      sha256 "b296769199e87ad714c348bf7c3c567209ef4ef255b270623ac3b9a0500b8cf7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5141/magpie-cli-darwin-amd64"
      sha256 "e8aeefe2d9f09c8493129ff5b1eaef632e2552d0d49bc4ce0babd9312fd2423a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5141/magpie-cli-linux-arm64"
      sha256 "1d5d4d9d6eeae4e6309ea1065d787c09fc004794776d3b148d206dd329bdb5fb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5141/magpie-cli-linux-amd64"
      sha256 "6fe495a74b4cf2e03c826c8676dae3f91ad096dcc52941e393d9e7f1c4ffa5e3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
