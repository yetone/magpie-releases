class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7605/magpie-cli-darwin-arm64"
      sha256 "8ab0b106e3c499e546acced8eaa8a7dee9b10b152c22d24dc5c60e8a07eb98f8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7605/magpie-cli-darwin-amd64"
      sha256 "4b42ad9cd859fcb901908a0c294a1f538e1c2b90d7630c5e09038434ab2f0d29"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7605/magpie-cli-linux-arm64"
      sha256 "388494f9ceab2bb17dbccd0e336b32f1cf69afb00a36ffa1fe0b3f5151c991f6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7605/magpie-cli-linux-amd64"
      sha256 "bf560286ec3ab4ef0acd2df7425aa93109a42c15e28d045f25475c8a03073f33"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
