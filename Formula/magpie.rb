class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7070/magpie-cli-darwin-arm64"
      sha256 "6485c4dd0cd78d3d3816abb63e4214aca674b0564f5bc7b5e1aad63e38ad3db4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7070/magpie-cli-darwin-amd64"
      sha256 "f5fd8b3f4968f10ea99779e2bc6521239f2b71cc7e24b78c37618a2ecdbf74ca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7070/magpie-cli-linux-arm64"
      sha256 "ef470d3ce95b4095257761810965453272f4707ca9c4fe0945f964b0c4347dde"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7070/magpie-cli-linux-amd64"
      sha256 "58e11cd14199fc54dd7643729811e323c6c9fee59ac14013a3fa92b490d2f074"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
