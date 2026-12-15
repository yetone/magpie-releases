class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6541/magpie-cli-darwin-arm64"
      sha256 "0d862c7a1478e8eab3bc2fdbaefc5330fffe21283054ca096c166e8df73c43d6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6541/magpie-cli-darwin-amd64"
      sha256 "c97d4fd535a92cf7676350e0a061c0f7c7b3cf22cfbbf38ed22700d7dd676baa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6541/magpie-cli-linux-arm64"
      sha256 "ce8ad13501c1d1f13532f63bc8409080546134d88f484babd210a443ef4a8d52"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6541/magpie-cli-linux-amd64"
      sha256 "4460a03fde7528963422b7b03f865bf1b2d50b27438679f70ee6ba9eb56ae45e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
