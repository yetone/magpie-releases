class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6610/magpie-cli-darwin-arm64"
      sha256 "9443f1d6aa040dfc331c121187752e6674f26910f4ce8d63be235e2c55c7aa76"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6610/magpie-cli-darwin-amd64"
      sha256 "73b0fa2421078f43777c4bb696880abf0c92b4bd8a5acb259ab95dae028004a1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6610/magpie-cli-linux-arm64"
      sha256 "0251c9acb2a0abb4a6895b0baeec11e9905d93a6d11ddf6d2a617d890356a5fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6610/magpie-cli-linux-amd64"
      sha256 "b7dd41fee3e80d723058eb612aa76f45e51f533fd75de256da0948daca788126"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
