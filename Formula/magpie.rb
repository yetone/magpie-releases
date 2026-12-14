class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6472/magpie-cli-darwin-arm64"
      sha256 "549b5f2f059891f883851a8bed747e8ce55dc86eead4169163ab7c16a5c9eaa3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6472/magpie-cli-darwin-amd64"
      sha256 "e440ffe8f9c3f39bbfd2e5b5b82c71142ab50403f9da93e2271f7a9e3f115166"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6472/magpie-cli-linux-arm64"
      sha256 "27ae3bfd42f6d32861fc6ee80629693c07878da6cb1ddeebcc770522448daab3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6472/magpie-cli-linux-amd64"
      sha256 "e27a76411a17ea7c1a9c824e21584fe6d310a8f90a818368b0ca1823ddae1262"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
