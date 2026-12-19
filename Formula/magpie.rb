class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6821/magpie-cli-darwin-arm64"
      sha256 "bc4c1cec53196840cb6455b07f33fcfb0fa58f1eea4bd96d1e70ae2f73fee214"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6821/magpie-cli-darwin-amd64"
      sha256 "c293ad125693150a2055965ff2ea2df7ed49fefe0b76f0430a2e6915734231a4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6821/magpie-cli-linux-arm64"
      sha256 "71ba117eebcca1073eb858182460ddc910817d93ed9b9176e4a3e3457a95e075"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6821/magpie-cli-linux-amd64"
      sha256 "7d7cba0bc72751dd7e29d626a0394fc562fa495df99e81cf0f87b616dbf540f5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
