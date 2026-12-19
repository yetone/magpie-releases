class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6798/magpie-cli-darwin-arm64"
      sha256 "7beb5918a5d3d33440a9e9c242d746de583264f83d29568c7093db6d22ef30a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6798/magpie-cli-darwin-amd64"
      sha256 "083d627690e33ce1bb36bff907a5d1485c0de5c43e6cba4a20f0c036c98b9f8d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6798/magpie-cli-linux-arm64"
      sha256 "3729565fe287742ce3c007363c6d7d3b3c3bc60de74a8d40392fc6db42a872f1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6798/magpie-cli-linux-amd64"
      sha256 "f2a4b1d109380501f9858fe12292c2d1bbb9a64050aee013be0174b191ed9996"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
