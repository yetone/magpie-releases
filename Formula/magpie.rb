class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6241/magpie-cli-darwin-arm64"
      sha256 "736a3635a32c90bf70b658b833518e53d80eedffed4daa7442cf00c579f38b28"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6241/magpie-cli-darwin-amd64"
      sha256 "1fdb50a50ff27e6fbb9b8201d3c341cedf915a092f2e7e41cd73e2daf3742382"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6241/magpie-cli-linux-arm64"
      sha256 "1083c95c94b1dbd359c0e63fd9f36dae1d4d21f9cf534f603315e02d159af772"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6241/magpie-cli-linux-amd64"
      sha256 "757aff0f1418d6be735580d9c95059bbd913ed24423e3f61d226198f776e5ee0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
