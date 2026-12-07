class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5913/magpie-cli-darwin-arm64"
      sha256 "ab099d5d280f0db694145576930ecae43e0acb92bf29fc4c937214652b435885"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5913/magpie-cli-darwin-amd64"
      sha256 "227fb97048311a0e9e10565feab69156db4a43a9284d19f96feffd9a7eedfbf2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5913/magpie-cli-linux-arm64"
      sha256 "3037fec8ba6ad42996a25efcce93af022f796ce4fd017477a720a026788854e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5913/magpie-cli-linux-amd64"
      sha256 "7de4ec950c99c57bc0e720851d558c48137a302d4129e275dfe08edcf0384d48"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
