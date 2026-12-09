class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6026/magpie-cli-darwin-arm64"
      sha256 "61ac3ca750868ab234de74a7b0342279846f1f20ac25211a7d4b05542285b3fb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6026/magpie-cli-darwin-amd64"
      sha256 "f24dbaa1a4e4120965e65abace2b3862e829abc11c9e688376c6b2629f055b60"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6026/magpie-cli-linux-arm64"
      sha256 "0c37dbeb099fd843a4ae6cf4c5c4f7415ddd5948fbf07fda3f4e9fedca8167d0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6026/magpie-cli-linux-amd64"
      sha256 "c218413711ccab89a63b9413ebc521b39ce373453f279242ec643a9fb2e6db90"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
