class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6060/magpie-cli-darwin-arm64"
      sha256 "03b1421ab1978869a153c631b13545148200e038377cbf1e72e084af717b6623"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6060/magpie-cli-darwin-amd64"
      sha256 "e9e0163a251187e18989c1c111b2a657dcf87d9c9dc84510f2781cd5f6e54c7f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6060/magpie-cli-linux-arm64"
      sha256 "01cee6e373c4697d4572de93bf95edd88ad0b5b1cb4689e423c80b8c4f1a5c77"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6060/magpie-cli-linux-amd64"
      sha256 "4af20a7e694d2c4d8fe70ac135132308d28328a6d947295e9c2bf49d0cac1bca"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
