class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6842/magpie-cli-darwin-arm64"
      sha256 "448a31e2b2b4375ad63746a54ac69588f8f98f508ec9829daf4b84bbc8a41db8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6842/magpie-cli-darwin-amd64"
      sha256 "1f11720829334db84652ed7dc746cd4d47d3a9d69b1c597a193eb85f97bf487e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6842/magpie-cli-linux-arm64"
      sha256 "6f72f01812f7b524d87e26f3d436bc0ed55a814dfbad0cb2cb76c21887dc3194"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6842/magpie-cli-linux-amd64"
      sha256 "a6cd94fcc18468a72a48f41cebf79eb549cf72d4222254dcc695d497b1f7a843"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
