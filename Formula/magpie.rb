class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5593/magpie-cli-darwin-arm64"
      sha256 "4cfa9a07998eef2e327e27629620f4c06a4a3baa91d4dbe42ea6e9313505f3b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5593/magpie-cli-darwin-amd64"
      sha256 "47f83c5f641edc39166221a37c12d251a11b7eab4ffd6e0c64076cd2156fc77a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5593/magpie-cli-linux-arm64"
      sha256 "920544fb11d8faebe7eb4f1aea07727a23b7d90722ac6c3db700682f47ac869f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5593/magpie-cli-linux-amd64"
      sha256 "bd6da88c87b6a408ae282ef0020164ef4f897e18e200c6ba15feae123f89dd36"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
