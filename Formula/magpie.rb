class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6065/magpie-cli-darwin-arm64"
      sha256 "8fef9dd9a1ab319b9e117658994a1acb9844b5602e1e38bfd620a9f1dc3ae33c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6065/magpie-cli-darwin-amd64"
      sha256 "cd7c1c6e6e07aa50a5e41ce9d7b55f56cab70766e4a5e4578d736c7a9df9b63a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6065/magpie-cli-linux-arm64"
      sha256 "78a5b6fbf539a25fe388a19725e096acaa81478ee748b9b2bfb69b0a245710c7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6065/magpie-cli-linux-amd64"
      sha256 "71f259b39f7e73a89268ddd0d273f7cd54d4481588fa40e90e592917488ed64d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
