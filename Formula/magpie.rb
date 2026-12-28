class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7936/magpie-cli-darwin-arm64"
      sha256 "b74e261917e16bd98c6bd27125a253f84df829a818d4abdd61d97f65f5be015d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7936/magpie-cli-darwin-amd64"
      sha256 "51169050b850b3c0ed8918d4c414dc8daeb994705e9fbc4a9a64699e595308f4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7936/magpie-cli-linux-arm64"
      sha256 "e16a39e67eed615044d013b183897584110dc8323f9bdff2085bed356135b793"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7936/magpie-cli-linux-amd64"
      sha256 "88ce8e89ca26055a5698d5b38aff97aeda0dccf5b0d55ffaec29d2821ad2b594"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
