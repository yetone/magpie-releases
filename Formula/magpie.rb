class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7247/magpie-cli-darwin-arm64"
      sha256 "40d1c99bbe1b2d84406bbe8aa2d07ee5880be76607be929fd0b92d8d0767911b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7247/magpie-cli-darwin-amd64"
      sha256 "16f0dd4a6587e1ce7fdd78f1d37c4905145fdc681c4041cdbc6551df70ee0f21"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7247/magpie-cli-linux-arm64"
      sha256 "d095961e951ab932dc9ab2cb6e80574838b4c2e555c47b693389327206915b41"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7247/magpie-cli-linux-amd64"
      sha256 "0dda6c68747296bdbc29ed5cb711c798fdecb988c0b7be1e768ade68bc20481b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
