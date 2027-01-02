class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8279/magpie-cli-darwin-arm64"
      sha256 "423c8614d8f8711fc28959e056fe5410163ad43a2685a05fe03d04fcffbc876e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8279/magpie-cli-darwin-amd64"
      sha256 "84982f80483d2debe7ab5c312e9d861caa8b63036d2269106b39b03cb9c587f4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8279/magpie-cli-linux-arm64"
      sha256 "71def38af7d919880739e893795333395176a8d4c4707e09fe4ca73abe3f2142"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8279/magpie-cli-linux-amd64"
      sha256 "cfbfa7af906fd94abfbbaa2a5c2b3d4122e1b5f18e9b6ad7df59d987f56e7fd3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
