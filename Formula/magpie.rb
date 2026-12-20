class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6986/magpie-cli-darwin-arm64"
      sha256 "bf3e82f7bbd629b64ff1bc8f1be2c8e8992264999adbc5e729daaa541275315c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6986/magpie-cli-darwin-amd64"
      sha256 "92e15490933286c9235140bf4b0d33ebc066acaeee86321293084129fbe1ac93"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6986/magpie-cli-linux-arm64"
      sha256 "02b8512aefc8818b6f7ff0b3b78ab10a4e7049cf62ff6668ece7127848aaddb9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6986/magpie-cli-linux-amd64"
      sha256 "62f6f2a8e121b02f5b00569e48ec13fcc301d4c04d7a1634eafadd70fe24c11c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
