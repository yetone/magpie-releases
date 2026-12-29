class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8013/magpie-cli-darwin-arm64"
      sha256 "b34385323b06eb6b87c53681900c8b7e42d062002bc50f6106f87d9b3871053f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8013/magpie-cli-darwin-amd64"
      sha256 "d9401fc48ce48f9ed6a67a789929ab567d56eecd124e9ce6e9127ae6ff5cada7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8013/magpie-cli-linux-arm64"
      sha256 "faa6ea2aeec91d854f4501fa3cf21c5e9c59e8b5ef96397fe77ba7cbaca72466"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8013/magpie-cli-linux-amd64"
      sha256 "9e6d257e7f759d8c74b6fd5faad94b887c72efecabd1b9641d4275e6ab74bd57"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
