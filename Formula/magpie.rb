class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7570/magpie-cli-darwin-arm64"
      sha256 "25e370a5e4ed8749942c4dd31ae1d5448df03eba94323463d9a17c8651faaed2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7570/magpie-cli-darwin-amd64"
      sha256 "fadc1aec274e68241ade3323f0a63ce224ad596bfebe1129728b905b0639974e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7570/magpie-cli-linux-arm64"
      sha256 "ebb099f31e247c74fdfd24bf0b12a19b852188f04c3b1239087aa77f06ddef6c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7570/magpie-cli-linux-amd64"
      sha256 "0fef4a1e3ac415c68bed504fc866444e5e1d428b5de1432d9d9a82119e600541"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
