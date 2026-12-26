class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7740/magpie-cli-darwin-arm64"
      sha256 "ae4a311d4b49418f59c05381e1643ecda0a0daf4e9def935c0318c8de98565b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7740/magpie-cli-darwin-amd64"
      sha256 "9378dd3731eda01e1faedeb91d9d7429ec78d9d9709ad82315ae6f7f9e76f7b8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7740/magpie-cli-linux-arm64"
      sha256 "5f62dc5cb72cdf52beed69fc1bba6792baf8b3cba82376bb50aba9678b81d6ec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7740/magpie-cli-linux-amd64"
      sha256 "5d5df14d953444f12ece7503fd2f1d63bd6db2dee6eea3f7d47a4658458bb10e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
