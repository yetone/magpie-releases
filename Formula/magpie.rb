class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5143/magpie-cli-darwin-arm64"
      sha256 "2ecf74aadbf3af01b6771e38fc3adf6d14dfcf599a221d6bf8e2aa04ea3cad12"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5143/magpie-cli-darwin-amd64"
      sha256 "3e02d55ef53b202ca097abc1f1ed08e45ee92b1049ade172fb70f1e2cf352439"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5143/magpie-cli-linux-arm64"
      sha256 "66dad4c845c547bd531ccaa02a5b1fab2ceeaf936d643f2012a1ba4f1763c6e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5143/magpie-cli-linux-amd64"
      sha256 "abc37e44ad75429836745a78c414ba51db5e74faafc20dfdcabe4c3636894b28"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
