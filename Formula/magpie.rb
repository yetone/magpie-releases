class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8113/magpie-cli-darwin-arm64"
      sha256 "f6b5859c1621a85e54c2623e35a0994a0a06303a7d18143d07b9dd604b9fefe4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8113/magpie-cli-darwin-amd64"
      sha256 "b8e85962c3fb2e4d4c189bc9fbde6a2059702a0fd48d11e09c7b7bc574bfd27e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8113/magpie-cli-linux-arm64"
      sha256 "2bec87fdd1785e31e2006aef7f9eb8cc0c7071e48d9cce183438bd7de5543c19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8113/magpie-cli-linux-amd64"
      sha256 "1ea9ddf3e18cfbed71fa793da9d472c2708d04fa4e0b77d102ab656d46701516"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
