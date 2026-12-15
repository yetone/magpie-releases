class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6543/magpie-cli-darwin-arm64"
      sha256 "4a087fd507267437a40a17b0e99f9cb44cbdc6657e8199f1ecc31ff923facb37"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6543/magpie-cli-darwin-amd64"
      sha256 "913b6e05aeae50341afad60039526e0a86deafb457513b718a623dd44706cc6c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6543/magpie-cli-linux-arm64"
      sha256 "0168a3c35c0ec1be5b5bada7a6e70367e74605f8fe20bcc0e8d1e6863f3859aa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6543/magpie-cli-linux-amd64"
      sha256 "7e1ac1240370444f9695ada1b8f7de8aed1ea41dcfe030a6c60286d673796e57"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
