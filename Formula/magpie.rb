class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6558/magpie-cli-darwin-arm64"
      sha256 "8c78e0758fde7f91dcb222e784ef8b6913919baeca6c49835e1e6c176158efaa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6558/magpie-cli-darwin-amd64"
      sha256 "529bb355230152e502d9cafebc534d7ecd36c32549d356ae6a8d7dbecdffe14d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6558/magpie-cli-linux-arm64"
      sha256 "9dd1465b1d2ab9d3665eed5e8f12c85f07fd49b847aa19b01e2149cd7b5ece34"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6558/magpie-cli-linux-amd64"
      sha256 "294d10d37c846500a66bf5579a28da76149ee431e46987aac59eadc924c038e4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
