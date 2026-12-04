class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5679/magpie-cli-darwin-arm64"
      sha256 "442ddad1949aba7a4abaee8601c9bc8ded093ed3b9019590686588bc6824743e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5679/magpie-cli-darwin-amd64"
      sha256 "eb3c8c37cbcc23590357ecd0655afecf7c7ac7982b67532feeaede215adf3f09"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5679/magpie-cli-linux-arm64"
      sha256 "9babaf0060ac9e8addfbe7ef97e63d2125ed0772c8c90435ef1476f0d1220f9a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5679/magpie-cli-linux-amd64"
      sha256 "3b3a969309285ef3834b83527350f3657f4a87e2823a84272f8c85d15446a223"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
