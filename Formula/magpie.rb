class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6496/magpie-cli-darwin-arm64"
      sha256 "8778fde8485f839c4548e64612670287ac66a7e87f597e5b001d0403d327a9ab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6496/magpie-cli-darwin-amd64"
      sha256 "193377c165d47a5e51233a1d0bec9fa2410605f64b04d431b581e9536bef8534"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6496/magpie-cli-linux-arm64"
      sha256 "5bbbcf4252a4cfe13c474bd59188b609c671166739dc430f2bce6f047f69023c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6496/magpie-cli-linux-amd64"
      sha256 "667e3833235e7c3b35099e90f1d6780dcc441689726d0aefc9ccc7fd82d14cba"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
