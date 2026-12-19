class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6796/magpie-cli-darwin-arm64"
      sha256 "c5332067a9cc255627d65a998205f9caad897435de4f3ff71223547689c241fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6796/magpie-cli-darwin-amd64"
      sha256 "f367cd65f9bca581007fd2d37e7e2f85d64f266040c48c8f7c16959cc53a101d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6796/magpie-cli-linux-arm64"
      sha256 "4142ac003c933a03b3a0b52d4fcc2f0ee20a1684996502ec604e1400f3069ed0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6796/magpie-cli-linux-amd64"
      sha256 "6b2a23dab6403844264572b9835f9ba18e26c073509a2f24b569d41b9f16e9c9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
