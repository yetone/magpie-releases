class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5268/magpie-cli-darwin-arm64"
      sha256 "6a3ffab41de69e03b36bb8e5f38106171a951d18297c311970f1a22fac92e790"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5268/magpie-cli-darwin-amd64"
      sha256 "7c0bba5513600e8b100695d7442eaaf0beaa54281f46ba7f21b79bdfa855d653"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5268/magpie-cli-linux-arm64"
      sha256 "cbd6b512aa9a61143d9e272bbedb70d410847ca7bdc34ed9d0c5e29ca42670d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5268/magpie-cli-linux-amd64"
      sha256 "5e2bc095d20bc669a10ed08329906a65d39d8ac441e9204721c18a707338a990"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
