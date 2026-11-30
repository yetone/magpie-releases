class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5172/magpie-cli-darwin-arm64"
      sha256 "834d53a36199ce42976061ddd5af8f23d40e42107a2d988c7ae0c6084c19e1e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5172/magpie-cli-darwin-amd64"
      sha256 "7bc6f96a90e6135af2988b2c8428885407df6b2fd345513c7e74b81eff8f239e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5172/magpie-cli-linux-arm64"
      sha256 "17414efecfe2dc0540231e667092d4cebc7a6995c52b77c23cf3d8a514b38842"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5172/magpie-cli-linux-amd64"
      sha256 "5b8694820c8749259a777e3f0e8c07d188e90cc36f8398b38088e6b93fad30e2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
