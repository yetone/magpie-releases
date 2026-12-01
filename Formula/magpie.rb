class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5305/magpie-cli-darwin-arm64"
      sha256 "6f096ce727c6b2bc729e087d307869d64b17c9b5f08d1d89666b4656b21f63d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5305/magpie-cli-darwin-amd64"
      sha256 "a3360f714919d2596160b4c3eb25416b652d8fb7662a895905e9a17af17a9b4d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5305/magpie-cli-linux-arm64"
      sha256 "f6e38440cee42045669a6c039e34e08f880c4337a5035085769161dd61e6b737"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5305/magpie-cli-linux-amd64"
      sha256 "bb848fe18a2576fb497dc1243576dea855e53b89572cec0bad832f92447f011e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
