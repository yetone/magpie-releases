class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6289/magpie-cli-darwin-arm64"
      sha256 "128e8d9baf9e6323d2e4a1bbf27a19392f211bc02ac9ac40f2374b86999ece38"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6289/magpie-cli-darwin-amd64"
      sha256 "24bb339913314267dac7f21c815b15fda2a315e087fe5273925ce6584592d7c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6289/magpie-cli-linux-arm64"
      sha256 "8eae9a4bd9e9049635894f230a1fe31ccd6c07847c22fb19b48b917304554f93"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6289/magpie-cli-linux-amd64"
      sha256 "9145ff3b1ae615b08a44d83b6f149af517df1c00b469f27f08debee21cd1690e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
