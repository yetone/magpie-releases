class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6063/magpie-cli-darwin-arm64"
      sha256 "3d4c051eeeb773855675b93c56bd81d48e979c299544bdc6310459e6911f69ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6063/magpie-cli-darwin-amd64"
      sha256 "4a458d58392a091f0c77da5c5d895a1068dbdd200173af584d7ec1f78588b6f1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6063/magpie-cli-linux-arm64"
      sha256 "8e7f67b989cfcdec5bd47cbed03decb304adb6dbbbda39db25417ab7022cd74b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6063/magpie-cli-linux-amd64"
      sha256 "17348aab69140cd38d19d6274d5ddce274631cca012007d82e36b1c994e6d8fe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
