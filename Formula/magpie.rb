class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5906/magpie-cli-darwin-arm64"
      sha256 "c19901ed6390baf3e97565492826bbbb8354ba7efcc4573eddfa7086cd69356e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5906/magpie-cli-darwin-amd64"
      sha256 "d016bf45f9647f8001c931d31f8227bdabf5637565c6fe4f399971f325e38f92"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5906/magpie-cli-linux-arm64"
      sha256 "a178238d6ffcad94cde8bbfd76d2dfc97c9ee446c4017a5b8f053b604f2317ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5906/magpie-cli-linux-amd64"
      sha256 "c8cb51615caa905158cab3fff97d9a8bd7d84b4630840a04b04a78f35e60fa2b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
