class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5788/magpie-cli-darwin-arm64"
      sha256 "e18d60892fc5e3ae41f1425ea078a7cee18c6e45353f3e4f2fb76959213a9a8d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5788/magpie-cli-darwin-amd64"
      sha256 "e01e6bf7ca6fbb437db021fe6984a5798a8aa5f8004cc4c62a109bd1c2c8f7c9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5788/magpie-cli-linux-arm64"
      sha256 "1c26b4c60464c6d573771030f4e87333527baacbeaf80d13bb6a58eecd2737dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5788/magpie-cli-linux-amd64"
      sha256 "a941bc2c6cb0715de4a417c46474d6b4a674259c585aae446429a208b444f095"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
