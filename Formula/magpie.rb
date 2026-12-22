class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7096/magpie-cli-darwin-arm64"
      sha256 "25a056d825390356768db64c9b1ea247bff045d0dd970c27c71828610ef5dca7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7096/magpie-cli-darwin-amd64"
      sha256 "ab156a2cc4524030cb0c392041cad69a8f3420e0c4cbe130dcf10414d853ceac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7096/magpie-cli-linux-arm64"
      sha256 "59582552db685925063ac6a2282c2b7624142b0bdc9b3dc44f35d46e7870b77d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7096/magpie-cli-linux-amd64"
      sha256 "8db966cd997edb8da1c22d4af75341d1ed66c769ecee321a8216031c079650f6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
