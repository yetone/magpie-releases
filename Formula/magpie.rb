class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7917/magpie-cli-darwin-arm64"
      sha256 "99f7c9a01e5db78a919b924278d0f5e54a219dfa11acb6726a0bc131b98316c9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7917/magpie-cli-darwin-amd64"
      sha256 "175d39d2adde8f6ff3719e7cb345aab0bbf5cc358fe6256447067114a8983b47"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7917/magpie-cli-linux-arm64"
      sha256 "f72a1fd086e46c727b749acffa115e5867fb894090a4119371a3d5726efa7f78"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7917/magpie-cli-linux-amd64"
      sha256 "e6c7b87af9c47981f89d12f022c57aaa715b33f1251d3dfac64c2ca83c8a73dd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
