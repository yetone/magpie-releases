class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7479/magpie-cli-darwin-arm64"
      sha256 "f977b5b1ee0944fca8ff48d3e0d5cbd887c3824dadca4d7ba03bdd4237f8ff2d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7479/magpie-cli-darwin-amd64"
      sha256 "f64a7f610074ec538cc6c27745712349203e4efdef7cc7de99770492d456c5d8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7479/magpie-cli-linux-arm64"
      sha256 "ce283854df5efc206c7464469e42a2c39e7d3c3a31f72d8502f80512c34a309f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7479/magpie-cli-linux-amd64"
      sha256 "10fa0531489b49d017979f2549887f88b02daf29393b0076eb70d3270de55db5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
