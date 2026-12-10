class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6069/magpie-cli-darwin-arm64"
      sha256 "88e88c9347bd5768074a5df8636bf6c73b0aae3124734a1887c951d528dc9109"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6069/magpie-cli-darwin-amd64"
      sha256 "e6319d2c76c8a202d54a5afca7ba18cc598293e0e3331cc22bf0166eb21d6d38"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6069/magpie-cli-linux-arm64"
      sha256 "68b2aa9ce350802af59e903e6335a6367e91dc99324dec5435efa9ac6183ce54"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6069/magpie-cli-linux-amd64"
      sha256 "2778f0b985749e6f1a65e7ffad8387bf1ec60491d2885fe9d448dc6e24b8d625"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
