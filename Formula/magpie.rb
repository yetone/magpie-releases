class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5629/magpie-cli-darwin-arm64"
      sha256 "f1345559e6992116bdfbb7c81b58508643a50b99373b7598e55bbc6ce464b813"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5629/magpie-cli-darwin-amd64"
      sha256 "b006118252ee72ef35ed5d5d0da54c372e3e8bfcc87f0bc43ecb50bfc699f265"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5629/magpie-cli-linux-arm64"
      sha256 "6b610251c5a0ed94f37735e90ae61f8cba97ec424020da051e305287177faf89"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5629/magpie-cli-linux-amd64"
      sha256 "703b8ea1fb8ef050fea8ef416b9d2a83e8100be2c02b119ee3ca8f1efadf4f02"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
