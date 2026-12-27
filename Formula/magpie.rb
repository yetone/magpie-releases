class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7880/magpie-cli-darwin-arm64"
      sha256 "66af9940803778b76c2ac4585edae072165cb7dab064327e9ff36a6559f72757"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7880/magpie-cli-darwin-amd64"
      sha256 "e9460ab24c4ad87dd8c9a809e6e58be5dcbbba05e3d451ae0b7202848db5dd06"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7880/magpie-cli-linux-arm64"
      sha256 "eb4f96d8ac36296b238849fdf382067942f1c41e867792853cd6b0fc09a0b2a0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7880/magpie-cli-linux-amd64"
      sha256 "1cc5bc9c726977e164a92361fd981e4c8ea7021b279b58c45551c86e6dcfbe0d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
