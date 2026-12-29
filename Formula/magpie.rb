class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8012/magpie-cli-darwin-arm64"
      sha256 "11e6377a3bafdcae8b578a4ce0afcd3b47c84cd70545824e3eee25a3ed1da792"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8012/magpie-cli-darwin-amd64"
      sha256 "6a50031baf4523b9e622d26c358e6566d2b3e48545f96ef2fe66c32a1858a900"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8012/magpie-cli-linux-arm64"
      sha256 "c0529e49aa678555582f6a7a6f963686b3ac7cc5ef9c6e15b22d9053db97ec64"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8012/magpie-cli-linux-amd64"
      sha256 "78949427546b08147306dd0a332657b2cbb56eaf6ebb1bb0086c76dfb576c066"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
