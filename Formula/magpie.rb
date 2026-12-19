class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6749/magpie-cli-darwin-arm64"
      sha256 "11a66878b1ab4500e732ec043d7dfddaabdc2223c5328229b4842c754416e0fa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6749/magpie-cli-darwin-amd64"
      sha256 "be154f00591647730b4f3b368d98603076116e6ce8e01e96b38f1e35d250197d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6749/magpie-cli-linux-arm64"
      sha256 "de91bc8a4268d6b22ca1618b13da3747d12383adaa22d0fe330d0ca24f3bcf39"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6749/magpie-cli-linux-amd64"
      sha256 "ebf89e390671541d874025dde0c8c7e233202d3e4c40d2a80af2493ab0cd982e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
