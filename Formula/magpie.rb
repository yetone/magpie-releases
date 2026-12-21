class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7007/magpie-cli-darwin-arm64"
      sha256 "61f9baf918ece7d7443d440a46e9d01c44c005ef3446c6ca7cadf0cf73f7ac3d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7007/magpie-cli-darwin-amd64"
      sha256 "cb544a93a700ab88ca7d3a744a4d3db7e32929fbe8cc3d38cbf05c39850d3a09"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7007/magpie-cli-linux-arm64"
      sha256 "c3828bd5af6adafc9703eedbdcac72a80dcd80c8fd06b7e08d5c202e7eb01618"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7007/magpie-cli-linux-amd64"
      sha256 "27ab4ca962f9c89d5982f2a7a418873992026a7fb7d0fae67928fcf88f273808"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
