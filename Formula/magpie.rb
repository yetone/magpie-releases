class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6586/magpie-cli-darwin-arm64"
      sha256 "ed6c459c75b99ba96a52065af6ca94edb1fee30adf203034d0c367b7ecf568c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6586/magpie-cli-darwin-amd64"
      sha256 "85e05ff29a6f3af911d7647bf1ab14b51751256fb6d697b9513bfd808ed54bc2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6586/magpie-cli-linux-arm64"
      sha256 "7250870b8ebd3e807f1e94d4ea65d834a6b198222171a250d795a07f1ffacc98"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6586/magpie-cli-linux-amd64"
      sha256 "12a28cb9fcc1ea37c5af1a0caeb1e988281a81663fec3a8711d8be977e569cb3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
