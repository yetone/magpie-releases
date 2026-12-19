class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6803/magpie-cli-darwin-arm64"
      sha256 "7e2a9ef145bd6d0f67477f046fd22eea5df7720e7989fb60dc24dd1388054767"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6803/magpie-cli-darwin-amd64"
      sha256 "e0dd327086ced1a330c5b316a012168d08c0515fc38ebcf93b40d40ef8e3eb30"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6803/magpie-cli-linux-arm64"
      sha256 "1bc4546adf58bd6f546ef9221fa54814e2a0931c81eea659efc6f4c292ede162"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6803/magpie-cli-linux-amd64"
      sha256 "742a398fc54fabf64168f06975666dfebe8bf699248e4b1ac4c082b65e0ae9a5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
