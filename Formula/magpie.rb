class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7664/magpie-cli-darwin-arm64"
      sha256 "963d6742852eea1172dab3b761b63bf07b29a5523596c8dbde17cf9c07cc5111"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7664/magpie-cli-darwin-amd64"
      sha256 "b93257a564510fd6f55d989dbda2a6c236e25c88baba58cc708058c534c4c36c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7664/magpie-cli-linux-arm64"
      sha256 "b311f8617bd19e4c9b9c8555c7b1fa025ca91573fdef1c3eab948650901cd22c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7664/magpie-cli-linux-amd64"
      sha256 "0358f6930cec5fcd704cffddf0d247ffde916c7c9b14e70cd875532f7ae7fb25"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
