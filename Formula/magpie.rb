class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7292/magpie-cli-darwin-arm64"
      sha256 "0825c038fdefa48dc8b97c45006498d84f79d35ef54a66a9c26c4d3ed7eafcad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7292/magpie-cli-darwin-amd64"
      sha256 "57830b96540fe5aac5df06e779916a4a9337c3477a63d1ba9c8e4567859b6608"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7292/magpie-cli-linux-arm64"
      sha256 "c0be96580cdc14ed29290e152cba2cc4993311ca0826d783e80e3636d24cb42b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7292/magpie-cli-linux-amd64"
      sha256 "48ce84026d8b0dbc56adb075764ee6214b9f1b37d120740e15577dd0c3bc39d6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
