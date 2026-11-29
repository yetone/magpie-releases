class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5066/magpie-cli-darwin-arm64"
      sha256 "65afe465c035f48f416e125cca782433ff2dbab2e76961e4f4e699f0af164085"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5066/magpie-cli-darwin-amd64"
      sha256 "4220eec029c40177d6a4dee0ecd9f000f49902a929adb051df6320a05678d41d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5066/magpie-cli-linux-arm64"
      sha256 "376f6dd95511751183b9f5ad15d9480d7451efdc30fca9f075cc68fe7e9ed5c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5066/magpie-cli-linux-amd64"
      sha256 "479bf4bb6a9990dce546e13a0c6572b15a0b90795e510e79a7442c43140f836a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
