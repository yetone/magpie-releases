class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7722/magpie-cli-darwin-arm64"
      sha256 "8033f2b602eecb960f7bda3133b89e6b55935f4c01839d9e2ab80c9b3d3be663"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7722/magpie-cli-darwin-amd64"
      sha256 "30dcd66609750a1366e5da1ca7c7f3eb2fe83ba7b81ceec6401e114ab4ab52fd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7722/magpie-cli-linux-arm64"
      sha256 "000eb886f5fe1ffd2a21da8753d95573d15d58a47c0f10ae0365b240b638376e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7722/magpie-cli-linux-amd64"
      sha256 "97c7e1aff3cbc8d6a881917df13eaa591050db45333205a98732cec4e2899bb2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
