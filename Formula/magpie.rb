class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6058/magpie-cli-darwin-arm64"
      sha256 "f3ddcb4ffa6f58b1dd3db00a7daec41b0f41002fa071c2c3be71e3bbe6a1c151"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6058/magpie-cli-darwin-amd64"
      sha256 "189bb18ffd7c781094b9c198928502d643ebd346c11f99d57e1a639fdef4b0ab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6058/magpie-cli-linux-arm64"
      sha256 "4cd59dbb12da56bc1549a47187b5b7969b465fc82e58405f560d0a8f1205b409"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6058/magpie-cli-linux-amd64"
      sha256 "ea305110dd652d3799fd8282493a15886904da861ab08d1e30096760ee30c857"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
