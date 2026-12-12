class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6313/magpie-cli-darwin-arm64"
      sha256 "e9cd063e9b21f1b1504617e40ffc8ca784d8b6771e06f1ae6bc9ca63869ba2f4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6313/magpie-cli-darwin-amd64"
      sha256 "41b53a079cfb133ff4dbf66f577d360b9989a4da8493ba131a377935aeb8a64d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6313/magpie-cli-linux-arm64"
      sha256 "7eacf389afd0a994280b432878f2fe003dd4cba1fd9db566340aaa41d39eb1fc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6313/magpie-cli-linux-amd64"
      sha256 "cd658ad139ec1e856f75d23408384b19d12137669b2b41b1091f5f890b7c8bcf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
