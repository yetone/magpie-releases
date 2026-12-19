class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6775/magpie-cli-darwin-arm64"
      sha256 "6b7fad7c11951f91f0d5e7886cfc7604ec4ebaece06ffe55f8ef7a75f8f72371"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6775/magpie-cli-darwin-amd64"
      sha256 "0377c7445acf35ae500d0b2888f6d0505a01383f4e2234446916cdad540c68ac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6775/magpie-cli-linux-arm64"
      sha256 "5ea0c10b5893bb41a15cb777e22ba3797e296ba1e70ee36acab860d0c53f678c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6775/magpie-cli-linux-amd64"
      sha256 "9ccea0b5bbdd6ee0d05c86f184fb81ed3c68bbf3b72f9777ff60cb9b753a24ae"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
