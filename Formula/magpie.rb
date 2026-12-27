class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7823/magpie-cli-darwin-arm64"
      sha256 "b4e1213ac33c929c55e831cae37d89e2799445641062bf1455d7f979db230b4a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7823/magpie-cli-darwin-amd64"
      sha256 "efcf18495200f4d51bcef7da60033f8caf0972ff8b66d4ed75907b4be2eef137"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7823/magpie-cli-linux-arm64"
      sha256 "a7bc9bfbfff4d005bf392b3dfc630ba99868f0382940fc6b9b504ba98d0fc1cd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7823/magpie-cli-linux-amd64"
      sha256 "68195dcf25acd94c21c730ada97a1d15c743025371ce664958dc9108fb4b7c80"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
