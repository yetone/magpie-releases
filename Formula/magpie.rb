class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5283/magpie-cli-darwin-arm64"
      sha256 "7c6dd61098b7180b490cd2fb0d3822e169b39693c3b26d756a891046ee3bf629"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5283/magpie-cli-darwin-amd64"
      sha256 "2458d6bcb415579d0841de057301b74e17082a0311e2cd029947e4a023d98270"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5283/magpie-cli-linux-arm64"
      sha256 "df6669d8bdd23aa3fcb6bf41948284cd68717cb8ceb723ce08517c87187b747b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5283/magpie-cli-linux-amd64"
      sha256 "e3301fb991509d5733f944d08d592d5094b7a37e96d19d7f862a516a2a687a9d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
