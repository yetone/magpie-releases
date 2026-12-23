class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7132/magpie-cli-darwin-arm64"
      sha256 "914a607680bac9afd262b7df9bee529657d848fd4ae3bf9c38a2ac7a023fc6f1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7132/magpie-cli-darwin-amd64"
      sha256 "d9cbb5c7d946e4db08d1ee261246de0fdedcf064f089761d0d2051fc98d35e1b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7132/magpie-cli-linux-arm64"
      sha256 "64759cd15a922158be7a8bdfbb4226cb9f822f35cb0286b9a9e1434b70cde002"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7132/magpie-cli-linux-amd64"
      sha256 "ebf0b519620a11f34027f44e3421d72a5496356b261bf3189b3ff54481faaaf5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
