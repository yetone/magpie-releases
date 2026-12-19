class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6714/magpie-cli-darwin-arm64"
      sha256 "edde05dba85325372a8d964ee5f3d89ada374d6ac398c2fe5fd4b52875d3e8f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6714/magpie-cli-darwin-amd64"
      sha256 "44fe36a8e6ac3b2e39e01ce53590bcbb89e73f9456ecea27d90ec9510af3a32c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6714/magpie-cli-linux-arm64"
      sha256 "e89d4091b001fbecad320e7d06d5a5b281fce567d8ab0b6cbeb8f764730a48c3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6714/magpie-cli-linux-amd64"
      sha256 "1b850a741cc1682918bf5290a0642cdd11c3948593ebbb0f7c36f07a1d5f6bb6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
