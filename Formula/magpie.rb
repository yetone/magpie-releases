class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5129/magpie-cli-darwin-arm64"
      sha256 "01a4a6af5a0458958af39162d9f094d1d519d151c1d8d945e0252c5c7bb75609"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5129/magpie-cli-darwin-amd64"
      sha256 "6bf3b90a5789e700b2e9bea3aac3cdb71324c6ab45b7a8e87163437f84e7a906"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5129/magpie-cli-linux-arm64"
      sha256 "56fc3c0c7ffed7868b96a627028a1de88e4e57cb945587f51065207dfd8a8ec1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5129/magpie-cli-linux-amd64"
      sha256 "a406e752bce64830e547563ce37ff125199f39a0e55060f8ff919f19c647b7ed"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
