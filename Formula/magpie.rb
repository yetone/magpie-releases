class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7904/magpie-cli-darwin-arm64"
      sha256 "ddf51c338b28b5324cd8faf5e713e83b9b8ecd8343ef38e3857df386eb29e88d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7904/magpie-cli-darwin-amd64"
      sha256 "99ed7ba20e99d5dc192b907a4c3b73e6d71aec3531930bfedb8160163408fa7b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7904/magpie-cli-linux-arm64"
      sha256 "30e5c7a481517859302cfb961226e30ba6ad8f64ef71b210103eaf3b4da512db"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7904/magpie-cli-linux-amd64"
      sha256 "91d4d4a4c4ffc2b744c2cdc615875f50c2f81d0c2b4f76e3ade704fce7b4e191"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
