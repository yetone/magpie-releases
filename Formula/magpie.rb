class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7441/magpie-cli-darwin-arm64"
      sha256 "c2f9d6d183430b46c7750a75d8376caff03db7be227820928a7f019f91452182"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7441/magpie-cli-darwin-amd64"
      sha256 "3072554f0c4581a4d354d16c964ac84e748ffbc0e918eacab2d17cc1758e90a1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7441/magpie-cli-linux-arm64"
      sha256 "0c4405094fddf7d1cf1b36b48cb4a737b51adcd23bdb2aef0bd980fa5c4ea894"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7441/magpie-cli-linux-amd64"
      sha256 "a88daa41af2951ddc700149ec1c7cc05d835600987eb977b8f77ada028bf2dbc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
