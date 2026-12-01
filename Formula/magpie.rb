class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5245/magpie-cli-darwin-arm64"
      sha256 "e178c44f3edd97f91e1e6560252857455a08885651d8c50d9d4b45d968e80b82"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5245/magpie-cli-darwin-amd64"
      sha256 "ab9dd9a3b2f15c2c0923f7f2ec194bec72198a611a77c24009f123a1108d14c5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5245/magpie-cli-linux-arm64"
      sha256 "304d4d5338595d96d09bf6e767a84dc05ea8fa4789672287f4da3822cde6e026"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5245/magpie-cli-linux-amd64"
      sha256 "2fc84641e9389eaa0f0484140dafd808e876158f4237f6ac285b5d01a19a95f9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
