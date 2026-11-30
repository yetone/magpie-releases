class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5185/magpie-cli-darwin-arm64"
      sha256 "dbe0430f6f6785d66388f65e310f40466999fa2affba294d04c66b44a251c5c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5185/magpie-cli-darwin-amd64"
      sha256 "9694c12dac2cd9b5365fcdd5c08aae12ef56d5e152b81bbfd59524bf73c2b5d1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5185/magpie-cli-linux-arm64"
      sha256 "e4c41998a473c4c119622746be7e2e5141586d39a5ba640587387755d886b483"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5185/magpie-cli-linux-amd64"
      sha256 "f8ad9fdee034fad18f7f120d7e5017b3791949612121e9ae632d303949f41c2f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
