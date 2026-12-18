class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6707/magpie-cli-darwin-arm64"
      sha256 "1bd2425af590438b815ee21624ff5d6797be4cd6594cc7f37eba905352a03a46"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6707/magpie-cli-darwin-amd64"
      sha256 "f8228da184ddd688c6be906f02f4717bd9ee2b5f222eacfae858f97339434737"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6707/magpie-cli-linux-arm64"
      sha256 "cbfba4c2147673575763bf0ba262c758cca31e5e0e6f419450ff41b2405893bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6707/magpie-cli-linux-amd64"
      sha256 "e865c949039529ec1193de133e4c612b9253739504a40a9d6b0c9011e0cebad4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
