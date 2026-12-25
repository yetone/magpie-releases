class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7553/magpie-cli-darwin-arm64"
      sha256 "b80ac84fb90026b06e3b0eb4874efac9969ccf17c331453cb43354de31707948"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7553/magpie-cli-darwin-amd64"
      sha256 "9131acf896af871e682a5c19948d0bd788bb0e5382142218ef946b85a0451c47"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7553/magpie-cli-linux-arm64"
      sha256 "579f3a117bb94ac25a0dbd5fe48058952447215499eec7e3e5fa852dc0ea48f2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7553/magpie-cli-linux-amd64"
      sha256 "cd349e0a1d9452686026fc5d39b4e15ba13d4f7ef9ff603dd1cff910495f850b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
