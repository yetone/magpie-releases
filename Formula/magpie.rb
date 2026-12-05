class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5754/magpie-cli-darwin-arm64"
      sha256 "c4280c280eaf6c24dcdff1f627ecea97811622f113f6217e0550306c4333e830"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5754/magpie-cli-darwin-amd64"
      sha256 "120e87cfe61687c5567e1ee5a5a6a42268316e486ac7ec7802a7c03fbc302942"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5754/magpie-cli-linux-arm64"
      sha256 "1a06b046a682f9f6476f1d3b896d5aa0f0b1a74916b88d1d7a21533bb58a23ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5754/magpie-cli-linux-amd64"
      sha256 "bcdb5711277aa139e3f81eefcc2d09a20f55cfce1e8349ac08204356e0c16d64"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
