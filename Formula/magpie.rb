class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7293/magpie-cli-darwin-arm64"
      sha256 "d38a980ceff8c286c806fbd37e7d7fa167675e479ef83079de6f170bf0f4a539"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7293/magpie-cli-darwin-amd64"
      sha256 "3a2ca1d47ebc72a765591d6d97c63bc8e42b6311024d3df5cbfd15dac4835f37"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7293/magpie-cli-linux-arm64"
      sha256 "3245faf939388a086d2b2e28c84e3e28aec9dc34f7b9efcea0489c3262ea8633"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7293/magpie-cli-linux-amd64"
      sha256 "ed828c9783581c0004d06d53fb73d4af3c55fb472072847a3603851868263bea"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
