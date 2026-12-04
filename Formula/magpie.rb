class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5627/magpie-cli-darwin-arm64"
      sha256 "6aaef897ad87c3abc3ec551daf4e1e8285e71d8ac493498f3f9351bf19496447"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5627/magpie-cli-darwin-amd64"
      sha256 "0df32094f12be24059112563200a4be69e1ad58058a94f654133482323d346f2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5627/magpie-cli-linux-arm64"
      sha256 "237d91531bd46bab6fc0e9c904539cab6cf4b512fbb86d814ab591127489dc4e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5627/magpie-cli-linux-amd64"
      sha256 "847e46fa740f68de4eba823d8e61816737474e282fc0009268966bc88fcbfecd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
