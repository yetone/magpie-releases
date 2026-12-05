class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5725/magpie-cli-darwin-arm64"
      sha256 "7769333bbbcc881eb5127bb1e9eca4fb1a43e00ea4a83962a37e834d98ee0127"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5725/magpie-cli-darwin-amd64"
      sha256 "25ee90b6379bdae58bdd9531ac00c4065601df1b529caa943acdcd9a93ce4b75"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5725/magpie-cli-linux-arm64"
      sha256 "ba769f82d0a4a2dd57924347166b1b32f6246a85d74e0635b4c1800719cdb0b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5725/magpie-cli-linux-amd64"
      sha256 "65a8deb6536973144451f71ddbcf1ce9d55d2198658bdfd521f063c4c1d9be02"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
