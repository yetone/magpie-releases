class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7352/magpie-cli-darwin-arm64"
      sha256 "424d322bf92de5151b72c155595d7c29a964b255a0560ce54967702cfe96df16"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7352/magpie-cli-darwin-amd64"
      sha256 "9382217b1b8df1314f7f70b49b2e2775f4a469cdeaeb1ca5b340a2d259fd8587"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7352/magpie-cli-linux-arm64"
      sha256 "14e705941d2fd54ef62f812ed8b32aa0183cd049489e5545f9508421902d8b34"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7352/magpie-cli-linux-amd64"
      sha256 "aa2d1422799368b39cc8da33715b5ccd101f3fcfc4d0b8eca0ba72ac562879e3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
