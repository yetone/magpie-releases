class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5790/magpie-cli-darwin-arm64"
      sha256 "a8e4cd192a115b032b99a5adea820a7f6e129183b2511c5e12d7ce0747019e39"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5790/magpie-cli-darwin-amd64"
      sha256 "c529aad9912db8459677d69f888c193a41c4231fdf9d590306423f659b20ccfe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5790/magpie-cli-linux-arm64"
      sha256 "3bdb307243176571e2b3d77507bc0daac0a2d2247fae5c2eb19aeb812e17e578"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5790/magpie-cli-linux-amd64"
      sha256 "f882d75a20634ed60ec1d695ec26b9b42a354aa232526599651ed6dd5aa74a48"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
