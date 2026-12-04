class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5662/magpie-cli-darwin-arm64"
      sha256 "4c06182347e8637d11ef9c558c4299614ce89a3d5dd2a4a1dcbd738b9f90ea20"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5662/magpie-cli-darwin-amd64"
      sha256 "11d66617136b5d30da9f314a1ba325d4a8c6b5e17b9d5e1c0afb263f0baed67c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5662/magpie-cli-linux-arm64"
      sha256 "1a3dda0e5064d86e3f18a47d82acc5b90e1efe23818d43a5685f66ca85993da9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5662/magpie-cli-linux-amd64"
      sha256 "d2fdcd327f16375f6e65783a6925941b9dab4e545489c737cb260b81d509bd1e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
