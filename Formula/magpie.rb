class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5529/magpie-cli-darwin-arm64"
      sha256 "6765ad46cb9c0539860fd60c32c5a5e04b883a9f1f0e153c67269c8fc60656ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5529/magpie-cli-darwin-amd64"
      sha256 "802db26de747af6ffe5da6594b44745254a8b26732ea97b4752726cde7b92f2e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5529/magpie-cli-linux-arm64"
      sha256 "c1d9891c62debb5564898a8deefe3b6adaee217f0efe67f9073f7b6ae0b43004"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5529/magpie-cli-linux-amd64"
      sha256 "ad609429b4565e0cb415a052432c0d280c95dc0d9d8ec068711e8a3380c44248"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
