class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7677/magpie-cli-darwin-arm64"
      sha256 "0f703cc5dfb5d373524d40bb2369291c5244c455048960409f18d9baea55b357"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7677/magpie-cli-darwin-amd64"
      sha256 "d6fc12760f621619c60a46838f89c2c80a2319154d7ac4c32764af9f482476eb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7677/magpie-cli-linux-arm64"
      sha256 "dec82c453f1af6f513801a49f87e684684be7556bd860acd95af5b1caa06b164"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7677/magpie-cli-linux-amd64"
      sha256 "8baf60802ecc2222fd0e62bbce908ea17f52f3ad348fe7de30ed71cf29db5229"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
