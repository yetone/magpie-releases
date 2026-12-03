class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5448/magpie-cli-darwin-arm64"
      sha256 "e2b7eafab213610e000d5b5ed0c53fb8e1b69796d0740f5b6e07e885d0ddc272"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5448/magpie-cli-darwin-amd64"
      sha256 "9ad991b43b70d17bae377e52c93588f804722e7cc31019d39919cc5dc87b3ce8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5448/magpie-cli-linux-arm64"
      sha256 "46a47f639de878609b693777275054727154f02c3f57e68d9c6e37c4536694e4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5448/magpie-cli-linux-amd64"
      sha256 "a1c893e927020325cbdee011deb63b2a1337e507a7209bd2a808fbd0123e94a3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
