class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5620/magpie-cli-darwin-arm64"
      sha256 "28a12a967ba1add4c1044b099c1167d82ce19645f2afc771ee9b4677044d6bac"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5620/magpie-cli-darwin-amd64"
      sha256 "831d0d3d1d4682df0750032cb51f0351ba9f5c5b848e27ffb38b43d6d7b755df"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5620/magpie-cli-linux-arm64"
      sha256 "ccc38a252ab9eac8a44e5c8ee2c420fb4668ff6f6f6a9f3131395176ccae3a2a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5620/magpie-cli-linux-amd64"
      sha256 "f92e6552f9e0125dc3826231a40da4b9d8345e3620ee9f7f55f6dab9fb661736"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
