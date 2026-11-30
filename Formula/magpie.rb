class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5190/magpie-cli-darwin-arm64"
      sha256 "41b2600a045a9f8c8b5e485e66911499b5ce2f1bb71f4b91e44ec6a1a0503f03"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5190/magpie-cli-darwin-amd64"
      sha256 "be2247ae4b9f68b9745427a51e2101ee9eb25087e9b9d22a0321a876ed68a2b3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5190/magpie-cli-linux-arm64"
      sha256 "13515353b83d4b7b979c4357297708849b80a9b59e8e25129be08544d2feb677"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5190/magpie-cli-linux-amd64"
      sha256 "0caa459c458fa8177dc228d160fcbd0d651ce9d5549d24bb790c747935668c72"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
