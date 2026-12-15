class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6511/magpie-cli-darwin-arm64"
      sha256 "5d35d1581c076c703dfd9ad86f8f1682a8460e190eebe01375d64f5eb7f730f1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6511/magpie-cli-darwin-amd64"
      sha256 "6234d724b1f9c40a346a56d1838c9fe588d74cd9911ffd2cb91f04bdf216512e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6511/magpie-cli-linux-arm64"
      sha256 "1d28e4887ee315326d67e7d9b44e706e488d4b533883d93147552778b80d5352"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6511/magpie-cli-linux-amd64"
      sha256 "f218a90e6954757b838c8b58e80b97c8e5a42bfdc4345c36e08454d77a2058ab"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
