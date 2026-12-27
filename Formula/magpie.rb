class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7839/magpie-cli-darwin-arm64"
      sha256 "8de0ade992371bc860afb5039b78a3ae54b6950a6746b97d397ecbdba8d20619"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7839/magpie-cli-darwin-amd64"
      sha256 "5a5d0e26b3712ac53d55f4b9f89c8bb3635b3f0a31a4433dee3e092aa837ec48"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7839/magpie-cli-linux-arm64"
      sha256 "212b1d0d1595f0cb3dc6e58fc9f4a5abd1f0690cc255fc20f9e159eca9b40499"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7839/magpie-cli-linux-amd64"
      sha256 "7cededfb74f746ba126aca8d61265ec1f625563ea41842ed032a577478df86ff"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
