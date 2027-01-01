class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8208/magpie-cli-darwin-arm64"
      sha256 "28f38fcc730f54c32ec6f8284597cefe2cfdc307cb812f83d65bc9f8e01b1d19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8208/magpie-cli-darwin-amd64"
      sha256 "2be81412a7bd066842da9db35a4b4337f1de23a34ee6bbbb166105592d2a522a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8208/magpie-cli-linux-arm64"
      sha256 "54ffde4fde361925f4822743690ed5f6008009ab099ffbfb8684ad97d2646a2b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8208/magpie-cli-linux-amd64"
      sha256 "d59e11d76ee813791bbd744e35d678f622fa5213caef8990baea16f9b876562a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
