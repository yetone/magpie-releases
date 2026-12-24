class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7499/magpie-cli-darwin-arm64"
      sha256 "d2242e855b3fc3a3f67aa30f579daa26049ba2897bf6479721a075d4063e88b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7499/magpie-cli-darwin-amd64"
      sha256 "7b8076c97bb706c5bc62efdc3f135682af94537588cecc8a316e01527f1d77e8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7499/magpie-cli-linux-arm64"
      sha256 "0108b9ef9a72ae0bf64d982623eded3b79840250eca39b1bc14a95c349bbe467"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7499/magpie-cli-linux-amd64"
      sha256 "4c4a7aed241046585ed6c094f65cec1ce7a8642a9d498ea932e881f445238877"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
