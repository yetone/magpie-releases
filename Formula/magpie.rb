class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8070/magpie-cli-darwin-arm64"
      sha256 "74a0933dfc528362d0909d15e569eb769fd8829ff1b8a70e04997a58ff2b5dfc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8070/magpie-cli-darwin-amd64"
      sha256 "0799c171f5473a3b8cc92492d312bb5b74b9b2181403d399e78bad1f543cd8b5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8070/magpie-cli-linux-arm64"
      sha256 "14161821f8a105b0965fcc49bd3dfab7954967a43925e30f3445b85e8880b2d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8070/magpie-cli-linux-amd64"
      sha256 "11d7dbc4e8c3ffb3518ffe64913384f25608046c1030d170f78c62c5b376fa4a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
