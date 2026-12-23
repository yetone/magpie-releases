class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7131/magpie-cli-darwin-arm64"
      sha256 "043a318688e46add9520567d74dbe3add1af8507c67d984a7710bffc110f32e5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7131/magpie-cli-darwin-amd64"
      sha256 "13898285e4052cec00b2381898cf857c197d77079108c77a480577e6866f9b99"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7131/magpie-cli-linux-arm64"
      sha256 "4d80be176d52763ed4430dae5edb4088de1d8808e752e0b43dda8e487337b8ee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7131/magpie-cli-linux-amd64"
      sha256 "778c0d169c0866605f45fa487f065e492fbb46966c8d151346abf2c776467e4f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
