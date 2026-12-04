class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5661/magpie-cli-darwin-arm64"
      sha256 "6bb72530ccdc470628f373cd9e40875de9eefdc4cc9d23013cb0217e2aafc2e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5661/magpie-cli-darwin-amd64"
      sha256 "6171b2910f6cfef8bce61f541ac9aac458f0f11d4ef17cde5914d2e00d9f201c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5661/magpie-cli-linux-arm64"
      sha256 "f51b509d498c616e8f2e4e6397173f6243ed74496331d592d8afdc64aa5d49fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5661/magpie-cli-linux-amd64"
      sha256 "44aa753d68439856437f22d0faf79225fcb960ae766fe2d78415f7c3b4e64fcd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
