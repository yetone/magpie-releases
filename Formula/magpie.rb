class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6559/magpie-cli-darwin-arm64"
      sha256 "8ffde3cf321dd88a922ef01efb297729477382bd6d893a13f000d006b28be093"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6559/magpie-cli-darwin-amd64"
      sha256 "0490aa4aaa1fdffd3edd22ef216036664919946b2f4133202b011d59f97fbd9a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6559/magpie-cli-linux-arm64"
      sha256 "426f61d2a4b10c072fd55dbb20acba844da564bd8bddbb39d8c4c9b296d51d2b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6559/magpie-cli-linux-amd64"
      sha256 "5fb4b1ffcb1ae3f3ff65ed64483593d30c012ad7316cc6fdf6444ee96dc0aabe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
