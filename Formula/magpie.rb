class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6024/magpie-cli-darwin-arm64"
      sha256 "ebeed7415f861357c200a23a52f26154684de2b64159be02f910e42a228a4940"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6024/magpie-cli-darwin-amd64"
      sha256 "1ab24697a9081df4c7b74cdf3db8e2be9c327219c78e65beeee11e352cd8d53c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6024/magpie-cli-linux-arm64"
      sha256 "a03d9cc567c1b61e8a9844aa21e9b8a2fb178d1b3a8d50c9d33c4f4ae0523a05"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6024/magpie-cli-linux-amd64"
      sha256 "634448a4e77445a0c66cffee5b4b95acc07595eb273f21974c502c7a67c52423"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
