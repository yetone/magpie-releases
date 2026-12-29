class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7967/magpie-cli-darwin-arm64"
      sha256 "febb79ce2eaf4c485ac0c72ea71a75015e410cdf3b279430bcd80133435ca482"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7967/magpie-cli-darwin-amd64"
      sha256 "b4eb83e6cd81022659470cb407f7adbc08f303ef0fd6d9d706945426d2d39e12"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7967/magpie-cli-linux-arm64"
      sha256 "fdc963fedb901c9d1be398f623d0164654818f71dccae08be4794ef7ec717b36"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7967/magpie-cli-linux-amd64"
      sha256 "10db7df2b7b0f0a87a123d3fe1620cd6c0a8a95e092fd124cf3abc9555befd25"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
