class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8084/magpie-cli-darwin-arm64"
      sha256 "aff5a8118b2bb36d14a2b4372da50c661e8a5a03703f1c89dd60a07bd4b41687"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8084/magpie-cli-darwin-amd64"
      sha256 "43a77b41feb20202b0f1fc2dd1ab7914c56b022b6e166dd1f8eaa1c12486b6a2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8084/magpie-cli-linux-arm64"
      sha256 "47394c8934490e4dbdd6de1b1888a7bafad8cfae26c8bd8668d7667af22b7c32"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8084/magpie-cli-linux-amd64"
      sha256 "8b2b09c8dcbfd3d91ad2d430bed59c34cf942c749fb46f228dae197248be0a92"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
