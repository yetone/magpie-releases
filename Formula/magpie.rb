class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5930/magpie-cli-darwin-arm64"
      sha256 "f2c7abb56926899742e95c340df43c3f89f3860eb651e098eeeb577add1068f5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5930/magpie-cli-darwin-amd64"
      sha256 "13be22cc0d231a3b73970f7461f1643132f7452bd280edd15d574159b71a55ac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5930/magpie-cli-linux-arm64"
      sha256 "07e19504be9a739009567313c61fa2de4956cce5d9fff684aa9088f72c81951c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5930/magpie-cli-linux-amd64"
      sha256 "e496e3a154239fb6f6e5c6c99c8b67c8dd7dc993c100dc7ec1981d311bc9782c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
