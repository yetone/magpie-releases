class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7941/magpie-cli-darwin-arm64"
      sha256 "d28bbd3a957de11c0f3919c894e4c700c0b78c773e174e8a2cd712f96836266c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7941/magpie-cli-darwin-amd64"
      sha256 "2dddeb63f3d3a3b789f915f3eaaf1e7b98875382adf5de20c91cbfda3d96ee5c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7941/magpie-cli-linux-arm64"
      sha256 "e2e768fecc647eff1002b7638cbc2757459d60dc21ba63cb3eccd3c19efa2f78"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7941/magpie-cli-linux-amd64"
      sha256 "8fa40e2f1099145d6bf13ae2086080ebf91a9eabe9c35b873f44d05509f34bfc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
