class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7426/magpie-cli-darwin-arm64"
      sha256 "f44bffdf18f4d5fc2faf20d33b327af598359b349b8dc5629f15959ba7ef72c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7426/magpie-cli-darwin-amd64"
      sha256 "63991472cb0f82f57fec721e364ab7b57e126e0e1de7b00ba0227946b0baa573"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7426/magpie-cli-linux-arm64"
      sha256 "8726a6425048be1014d27940f8149ded661d1dec8d44073bdb724fe1cb986608"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7426/magpie-cli-linux-amd64"
      sha256 "deca109c2436297afa456d4809eca8d9c8d3fbf41887d070bb160f1bab00056e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
