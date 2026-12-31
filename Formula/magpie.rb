class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8129/magpie-cli-darwin-arm64"
      sha256 "8ab2ccbba650f2513c244652f66e8befbddefea40b6d8af0b1415d66f419395b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8129/magpie-cli-darwin-amd64"
      sha256 "014cf180e85d47a669a0d418ac6e35eabfdb74f7921821be151a5e2df303938b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8129/magpie-cli-linux-arm64"
      sha256 "2a8de8c3ba144c3e355a6ac7bf29feb19fb71433d83cf60203b2ab88fece430f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8129/magpie-cli-linux-amd64"
      sha256 "2656cbc7d149dc099b811b940332049fb94a77a016d364a4be47cba95b7debc1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
