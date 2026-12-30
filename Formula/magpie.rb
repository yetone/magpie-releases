class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8041/magpie-cli-darwin-arm64"
      sha256 "851cf70da881bad28b140da83fdd4c0f92bb48cfe20a4bc95f94cfb951f4aae9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8041/magpie-cli-darwin-amd64"
      sha256 "21f13e8715147d462007be9fa32149f0d41612a6a3badaba3b691bf867defb83"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8041/magpie-cli-linux-arm64"
      sha256 "4ade9b7e2b5974e7bd60125a9a7616e41168f033841e54f04b5a1e40e5b17f05"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8041/magpie-cli-linux-amd64"
      sha256 "69c0da948f3f848d019b4cadf21ce8f427efed117fa9fd47c2305c2a763c5246"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
