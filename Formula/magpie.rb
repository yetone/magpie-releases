class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7732/magpie-cli-darwin-arm64"
      sha256 "751b50a7f9d8abcea6a8fe41f22962332ecb5a3b3421a12d50cb37111ac0e21e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7732/magpie-cli-darwin-amd64"
      sha256 "d4800aca65be36368bb38eec39f764030082db6f9fa82ab6c229b790411aba9d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7732/magpie-cli-linux-arm64"
      sha256 "12dd5059a7e8ab3e456ddbc44decb71ced5369590a05116ae000827f4edba452"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7732/magpie-cli-linux-amd64"
      sha256 "863b3910f527bad415d60b5a203f64962ff13859c3d169248e27df5025fd04e4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
