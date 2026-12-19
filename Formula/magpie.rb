class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6724/magpie-cli-darwin-arm64"
      sha256 "e453e1381ecd4ac417fcdf29c26b0006f99f1a0b3a1a2676020202f052e4da05"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6724/magpie-cli-darwin-amd64"
      sha256 "d8b6d40cff465298666d4bb00b65e629c94484b48f6716e710df59e0c7f16295"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6724/magpie-cli-linux-arm64"
      sha256 "bf35bf40a4210a4ad23ace9915d61717740c0d531b052181717e6fbf4033fb01"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6724/magpie-cli-linux-amd64"
      sha256 "9d9147b9f93218862d181bc891e34417161ffdf96e27f5dae30a2708f64d48c1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
