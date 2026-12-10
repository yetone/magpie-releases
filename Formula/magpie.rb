class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6102/magpie-cli-darwin-arm64"
      sha256 "dac7df08b0d782a4dc430ac3891dffcdee3aec4539decd467de88710e4edae9b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6102/magpie-cli-darwin-amd64"
      sha256 "8d8043c5942fee0722db6a81bc38d3905729ae79e5074ecd8f6f540fda820e14"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6102/magpie-cli-linux-arm64"
      sha256 "1456f3e6a84ce33b84a35b584ea42c8eb4bd774e823ac5f4e477a7a8f67fc930"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6102/magpie-cli-linux-amd64"
      sha256 "358fbe33a961a6445f35050f4a7cfb6291a36060682269a463b9129205572a88"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
