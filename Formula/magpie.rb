class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7672/magpie-cli-darwin-arm64"
      sha256 "d803abce1ab41e449b37e78e2e608f9eb2ff6408e9c30b2f5101dd049b773b75"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7672/magpie-cli-darwin-amd64"
      sha256 "b50a450f2b26ec1cee8ee10bc2159f9acbe277ee88854499e0d5e635af879772"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7672/magpie-cli-linux-arm64"
      sha256 "6e95d8b1c6f4d38aae9ee05082a9ecf5c7c58cf9aa8fc435448a48f0ff306ee6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7672/magpie-cli-linux-amd64"
      sha256 "50cfbcf9bf19421cf8e956107ed10c0c150483d43dc8b5b450f80ce4b40df4ae"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
