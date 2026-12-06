class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5792/magpie-cli-darwin-arm64"
      sha256 "7641098289d7c39a9107e6a12cf2dada44fc78ce765ffe59ea38e6315939a205"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5792/magpie-cli-darwin-amd64"
      sha256 "e08fbef8a8e7124880a7cd4735fedeb108c81358a36a3c1700aa7272ff5429c6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5792/magpie-cli-linux-arm64"
      sha256 "695dfd679aa9506a69c8616bbf1a3920f93745baa5bf64f6eb35bba547bfb6f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5792/magpie-cli-linux-amd64"
      sha256 "4e2ed5f93adc5c4210f6370177b2fa1ad128d7d866d49b31c6e15f9b53becdf3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
