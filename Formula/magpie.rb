class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6465/magpie-cli-darwin-arm64"
      sha256 "8c55255a52cf97630906fbb812ddd8b49d12b418245f0a7d7d391bb1a3b647f7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6465/magpie-cli-darwin-amd64"
      sha256 "854c823efaff093fd7e094432084ad0ace5f2cacff561d723d530a6ab4700426"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6465/magpie-cli-linux-arm64"
      sha256 "dd9fa87738535e6b4c3b63700d7987cccc917e546f9cae9f765ce03bacf40a96"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6465/magpie-cli-linux-amd64"
      sha256 "2c9dbd94fabc50ea5836a7cac886be38244b69d3e4583edcf1c79265b51f2160"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
