class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8260/magpie-cli-darwin-arm64"
      sha256 "96b38a0c3823be7af36e470e2d1ae1b0f40cd5f3fafffeaafd502319e1630dd9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8260/magpie-cli-darwin-amd64"
      sha256 "325eb2931e53344b70071327fa7b970f098d6aed20cb37415814b6363c9d3496"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8260/magpie-cli-linux-arm64"
      sha256 "d22239ac8353f8d4b26fec2d4ed89e5665b08fc54fe96916bc694901c37344e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8260/magpie-cli-linux-amd64"
      sha256 "1a1335c517808bf6e2780da9f093bd307e1345094486016e875a581bca9706e3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
