class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7217/magpie-cli-darwin-arm64"
      sha256 "9de8d533eae95606645a5ee017fa71ab66d39976cd6a75f39bdfae8a0a7851f7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7217/magpie-cli-darwin-amd64"
      sha256 "7d8f2097dfd57c6e4a9373e3733adc3ed267a9c79fed52efe23da0b25d2fa80e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7217/magpie-cli-linux-arm64"
      sha256 "4ad29292a01c3f2fcab18cf82da2629624a4f863ba7f892bc1bb0f78f2b3b3a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7217/magpie-cli-linux-amd64"
      sha256 "7b0516764bbf7de72d29f3df27012323d37543ee6233a17b48a10d91d02ab45b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
