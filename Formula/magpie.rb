class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6585/magpie-cli-darwin-arm64"
      sha256 "49bcbeb759c61adbba053a0bbecaf3d5ad2eec0d43d9d4de8f6112d753ba1e06"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6585/magpie-cli-darwin-amd64"
      sha256 "40d4c022813c6205e314d621aaaa589d7b905e7d9d609ef702d3b707519c683a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6585/magpie-cli-linux-arm64"
      sha256 "e3a690d3261626f9a93d44299dbbea49e49256b9c9c77307aaa139199f39fafd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6585/magpie-cli-linux-amd64"
      sha256 "963392ad18abc95898be034a1d3718a9dc43015d1832c5bec17be5feeefcfaad"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
