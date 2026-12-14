class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6451/magpie-cli-darwin-arm64"
      sha256 "64b0284ebf195ab246036989c5ca0e6803eef489a08430d3e21d91424d5587f4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6451/magpie-cli-darwin-amd64"
      sha256 "22a12d1cbffb308ece598165e1aa9bd262495bd492b6374653e4dbb60d934f1e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6451/magpie-cli-linux-arm64"
      sha256 "7c556a21e9c653c806db76f2bb399a0115b8823bc73f24b59617c751bd92a50c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6451/magpie-cli-linux-amd64"
      sha256 "2f71553a8689076ff455092bb26dd9d5a45ac1219ad8ab847c196ea9ca64bcea"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
