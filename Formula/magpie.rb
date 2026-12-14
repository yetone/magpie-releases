class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6456/magpie-cli-darwin-arm64"
      sha256 "f8eccf8397accf88150d20cac77d3df3703379aadf99e7e022121bbd536c6184"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6456/magpie-cli-darwin-amd64"
      sha256 "42587de89a3b6a05b28a3dfa79d8addc6d3da3c20ef9178e2c3d13d1fa53253a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6456/magpie-cli-linux-arm64"
      sha256 "6d011dd7553b19ae60d68cf317383b598ae2540d646626844715a1f3c05a86fc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6456/magpie-cli-linux-amd64"
      sha256 "107a7818475eaa1319575e6d7e6c4b2ff3797c4c96fa910a8e631d3d1dcecf1e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
