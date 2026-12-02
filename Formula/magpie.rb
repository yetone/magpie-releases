class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5427/magpie-cli-darwin-arm64"
      sha256 "2a3c9fc2f2a4b2339f96b83451163aa33377507b4f66de4f0d6d1bea7e469e3f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5427/magpie-cli-darwin-amd64"
      sha256 "336688c0db9c0a94ce9f067748ecf3104c7a588223d658a0b96e47c7438604b7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5427/magpie-cli-linux-arm64"
      sha256 "875e90dc3ce160be3964e0c7cc129272801596587916f535c0e898dda638797c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5427/magpie-cli-linux-amd64"
      sha256 "b23022b05fcc3bc54613f4f41313ea5175bfff8307d746c5ebd1e9d6795dd8d7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
