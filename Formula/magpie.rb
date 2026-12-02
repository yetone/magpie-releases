class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5401/magpie-cli-darwin-arm64"
      sha256 "79c6a73a3639923a9ab82fad1b5f34efb272bfa7c68ab83dd5064d03773f6875"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5401/magpie-cli-darwin-amd64"
      sha256 "804ab851caa64e3a112eb309f917c8a82f7ac48a23c2b316a0211addf5887a94"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5401/magpie-cli-linux-arm64"
      sha256 "ea66c98db547118e4a422b81f8ad48d068d635da071518b703f576864b532386"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5401/magpie-cli-linux-amd64"
      sha256 "531d7dd3e41e21979d7c94f47ff3a6d84ffc6a751d561e78e879948fa60f9328"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
