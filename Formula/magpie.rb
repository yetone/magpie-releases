class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6866/magpie-cli-darwin-arm64"
      sha256 "3c07ca3e09fcd9492da4d4286fc48f2dcfa510fe481a749dca2143673ce6b370"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6866/magpie-cli-darwin-amd64"
      sha256 "ea6ce2c74a6a852c0f542125dacb204cf8ac7bbbc95b0f7e9357186ac0f89127"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6866/magpie-cli-linux-arm64"
      sha256 "f3e46fe6ba323b261d3275fffc64b4e32d0729596243af7a2381464139f8a567"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6866/magpie-cli-linux-amd64"
      sha256 "2abec80c2cd79c162fe6940d1356aadecac60833c583cd1682b352380fc2e37a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
