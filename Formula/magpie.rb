class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7134/magpie-cli-darwin-arm64"
      sha256 "def9c4fed5f08d77d868b02f9563b957547f4f1e7ecbd27aeca10c84c119cb81"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7134/magpie-cli-darwin-amd64"
      sha256 "64c389a4936981dc5ae8551f257dbaa4e42bd1f2a7c08b1a19e95810225b8965"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7134/magpie-cli-linux-arm64"
      sha256 "031739ffbb7be3f45ce3d57158313e58b30a83f88b9209a045cb75d960234d79"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7134/magpie-cli-linux-amd64"
      sha256 "8f70e2b288f59c42e3d8d2bb8a17d1d537bd845f13078d26c04ac92bdda9cc39"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
