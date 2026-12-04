class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5674/magpie-cli-darwin-arm64"
      sha256 "d809d51c733bc43f84e69fda11d5c27a15d257e8d466c61ac336d0a5caf9b2e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5674/magpie-cli-darwin-amd64"
      sha256 "b850a919881579ff218b248b1577d4d61c698e2d90562b8093013f05f2c5d2ca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5674/magpie-cli-linux-arm64"
      sha256 "ff7ce1a9b5618f02b28b2a69694f79c7f01e380d306528dab0a06ca739d78599"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5674/magpie-cli-linux-amd64"
      sha256 "26a9a81ca4b6630777d715607e7bd75f0d536f9929839ed349849b4e3a0a426e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
