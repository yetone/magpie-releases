class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5313/magpie-cli-darwin-arm64"
      sha256 "d4082b43223fab69974b41c9faab702de7a1647ce67e94af6bf6a6e40ce74c61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5313/magpie-cli-darwin-amd64"
      sha256 "fbe7dd7b0c2a93ab117302115779f70fcbece63c9a477195b8c978913bf31be2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5313/magpie-cli-linux-arm64"
      sha256 "8334340f5c24c624462d258e1d43adde292a04ff19677a470ae82339450ca518"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5313/magpie-cli-linux-amd64"
      sha256 "6f3190797ab25daf60685ef5efd48b810c659a752032e4ff35defcb1cee2f76f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
