class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6140/magpie-cli-darwin-arm64"
      sha256 "c47ebd2ff5608d8ef4c1ed2208268612ed0d2f6f673b786894c7a0ae19be62e6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6140/magpie-cli-darwin-amd64"
      sha256 "1efcbc7eaadbe03cf7558add4a2a617fa0e4d5a470265fd7f68fa4d75b9817a9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6140/magpie-cli-linux-arm64"
      sha256 "d641b897b411021effcf245d75bc13cf4a5773e647f03619bf58bd64105a8d90"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6140/magpie-cli-linux-amd64"
      sha256 "1bcd9bb4fdbcc38e6064d76f64261a50cf062ed254569005ee1c16c904fa58fe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
