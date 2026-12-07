class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5899/magpie-cli-darwin-arm64"
      sha256 "0cc85ad2b3038fe6807e699a1cfa83d8bc54d845b6d6c335d0bb2db477114fb1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5899/magpie-cli-darwin-amd64"
      sha256 "390a0dc31d9e63f52d6614347e446d4bc92b84ced81b47eb4f01895c0a0984c9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5899/magpie-cli-linux-arm64"
      sha256 "a8c8c571e1c19f155317dc09348d2306fe523e2b020d451c5ed5dd572cfc087f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5899/magpie-cli-linux-amd64"
      sha256 "ec70e074c724ee634089b56a9cb386f0b9392378df6a24b8ee7cd9b2866a01a4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
