class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5835/magpie-cli-darwin-arm64"
      sha256 "9c84a1ddbcb29390b0cf77e5bb9ed182ae6e377649ae949f4e88196512c76fde"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5835/magpie-cli-darwin-amd64"
      sha256 "9d6dd305859b50d0b9bc6004298aaabf081ce2d51de263fef0e08f2161ee708c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5835/magpie-cli-linux-arm64"
      sha256 "888fb12d9f7ca2d08c51dd123dd9c7baeab20e83e931ff78786bf786d88f7df2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5835/magpie-cli-linux-amd64"
      sha256 "f8ca648009a09ac6c20fd03f05538e93e1448332c30222590eb28bc7399ea3b2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
