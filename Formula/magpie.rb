class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5479/magpie-cli-darwin-arm64"
      sha256 "c71016cc325d9cd052e14fed4d3e0d92e3456d05743a7d1c28c023342af53a21"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5479/magpie-cli-darwin-amd64"
      sha256 "d05e1ffbca94b19caa5007a7cc7c5f35db625e0a17ecda1e4ca941f93bc37066"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5479/magpie-cli-linux-arm64"
      sha256 "2917d0b198e1a8b58b008bb510fc919abbf24ef54b92e3ea8ac45641163dc41b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5479/magpie-cli-linux-amd64"
      sha256 "62b168f6d49ef31f59bdcb0e27a4466b7a615df8a32581156cd48e4909dac803"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
