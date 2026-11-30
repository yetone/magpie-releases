class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5154/magpie-cli-darwin-arm64"
      sha256 "dff1f42440bc46e3e5203a71c299b1018a5b5120446364786c5a31503ab1ccd1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5154/magpie-cli-darwin-amd64"
      sha256 "b790fe8256303cd4bd9ff2a8a877ce7bdb5345dcd637b5a89d745bccb26f3a50"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5154/magpie-cli-linux-arm64"
      sha256 "0e7513ceee323e2f6e5b1b27a082056666db5fb22a54917ac2a948abd7715f6b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5154/magpie-cli-linux-amd64"
      sha256 "2feed7a3065d1c02a67e75bc4528bd9fe0ff3c8dd5f9aa3557858b56aeccff45"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
