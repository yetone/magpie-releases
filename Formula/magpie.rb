class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7030/magpie-cli-darwin-arm64"
      sha256 "66714ae49fbdf8271320b02c6e51c98b6c20b801d90a36bc2bce8fbf72cb081e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7030/magpie-cli-darwin-amd64"
      sha256 "56f995a4362aaf9d7ff3241f18dd5e6d2be53d5790baea53cc1cec4ca0e7f857"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7030/magpie-cli-linux-arm64"
      sha256 "64de3c30355eb7c0f81f654093e529f80a6f831c6a9e9dbe9959fde599a40b88"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7030/magpie-cli-linux-amd64"
      sha256 "ec8cbdff12a2698b618cdaee500f73bac372dc66899b20a5f6e263445df75fab"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
