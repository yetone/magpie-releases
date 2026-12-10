class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6139/magpie-cli-darwin-arm64"
      sha256 "46a9d2691509757f41b193fb78fe70ffa5b4b18b768be8d0f561d2d9dfb436d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6139/magpie-cli-darwin-amd64"
      sha256 "172194a66252e3d5416a0da9a2a78bbde37baf302f54fb328df540035fea907f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6139/magpie-cli-linux-arm64"
      sha256 "49c5cc65cf0b761ff712afaf078514faac8ea5d844f36f24b151069c4a125dfe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6139/magpie-cli-linux-amd64"
      sha256 "571dca7a1c737e3df284b88812face721566f9e8d51af27be4209d4e40b560aa"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
