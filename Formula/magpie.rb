class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8272/magpie-cli-darwin-arm64"
      sha256 "9ac4088828dd7050788091ebfe5e3d5dd423df380c3e3570d90c72f68d7f49cf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8272/magpie-cli-darwin-amd64"
      sha256 "71a3922545a2aac9acbb39882ab0ad1f0fce3e6cbbf4a0fa328fb2e87032da44"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8272/magpie-cli-linux-arm64"
      sha256 "33a4a7303ef0ce84a6dcbd0cbeaf5de8fd9ee4dc4cbe4aa0485782a44d4a3bf5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8272/magpie-cli-linux-amd64"
      sha256 "b8f3395346139ee56d49c87367147891878da755572bf9e78d444e57f75d64dd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
