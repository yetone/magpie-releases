class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7828/magpie-cli-darwin-arm64"
      sha256 "13a84cbe308a423e33b0a4d9b81b11fcdee3e4a94779a9e841256d633aa2cf40"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7828/magpie-cli-darwin-amd64"
      sha256 "446c3b29ee7ab223963b124f745ad5cd9d791a3604a2d2b2c0c5f4a98fd17491"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7828/magpie-cli-linux-arm64"
      sha256 "b88d45abfb6b705b274c2bdc6468b76311a6e44a4707de24878baf9c7678aeba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7828/magpie-cli-linux-amd64"
      sha256 "a5f836bbbc2c5201d514f86a7bae3445fd92470a259f4f8f5f7e96beb5c3a9f3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
