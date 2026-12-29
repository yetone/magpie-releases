class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7968/magpie-cli-darwin-arm64"
      sha256 "924deefbec0dbbcc52ccd3963c8448b422fb4e14c91a2080747fefaa0427e61e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7968/magpie-cli-darwin-amd64"
      sha256 "69202809a06d431063e6cbac39aaf9ed54c72243ff939a9fc9240d5d081f08e2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7968/magpie-cli-linux-arm64"
      sha256 "93f03599638d3b4576d6ad602a087944db38fa1aa23646d35cbf43e194406112"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7968/magpie-cli-linux-amd64"
      sha256 "bbfee282b083d682418fdc3709bb3814fb12965a0a7284055de724e300b6fe3f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
