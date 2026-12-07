class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5874/magpie-cli-darwin-arm64"
      sha256 "20ac9eed179c80ade02c1bd9ef8b6d99b2139752bb86c93f71784c3ee587d640"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5874/magpie-cli-darwin-amd64"
      sha256 "27cf29c35c6fe7d69c0af3b9ba871eea4f6fd13c11b336c5c8bd78ed5300164d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5874/magpie-cli-linux-arm64"
      sha256 "cfdd0401e628992ba47c54763a595a811f54f6086778398df9de5fcc064545d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5874/magpie-cli-linux-amd64"
      sha256 "c349eb2158eba6c519d73110dcbedf4ee822469bcf71602bc2f8ff19bf06b66e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
