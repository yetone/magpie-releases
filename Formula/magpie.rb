class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7052/magpie-cli-darwin-arm64"
      sha256 "ffd90f7f6b0a12728fbfe9ae9a3ad4d39c2d648524ea20edc9ba3bb852f9f0c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7052/magpie-cli-darwin-amd64"
      sha256 "f2bd14cf69cbcfdfab6c7b9ebad55f9b5565a40180e1b53d3b53dd884bda2501"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7052/magpie-cli-linux-arm64"
      sha256 "a46cd604cbb849802fed4e6824e66a51a93d2456dedd44a3bc612ce53d6c96ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7052/magpie-cli-linux-amd64"
      sha256 "c8945a3058dc0c4d416c6ed124668fe5d98e1b3e1d8823303008de8df51b21f5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
