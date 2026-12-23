class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7297/magpie-cli-darwin-arm64"
      sha256 "28898b2dadfb50735a83525eafe21addeadfea8f3475617713d2fabe12f18ed4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7297/magpie-cli-darwin-amd64"
      sha256 "f30d21c616836e941d89b0604e181c50dfeb1d15d8e28e84655ef1be527ffdfc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7297/magpie-cli-linux-arm64"
      sha256 "8ae88a085351adaa857ad6c2531f28b923c86a00ee5ba14f099e75967baff55a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7297/magpie-cli-linux-amd64"
      sha256 "8d4c5e45e71cdb4558e1eb3e34f4e02863e241b613781112f4eefa7a5e7d4889"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
