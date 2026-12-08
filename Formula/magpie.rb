class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5971/magpie-cli-darwin-arm64"
      sha256 "78c7cdd2aedf532cc6ffafe9dda4510a289fbafce69f24349390b0e12d02eac5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5971/magpie-cli-darwin-amd64"
      sha256 "7c371b0f427cbc465adb31a8c82cacafee2db49ae94fb7130af30041758a3c3a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5971/magpie-cli-linux-arm64"
      sha256 "89aab7c3740f18101246227c288108fc5caa883a3f24b2f2f6263e4b229e067a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5971/magpie-cli-linux-amd64"
      sha256 "8ffc3015d76769f1ccf3d3872c130f7d21debd35ae934f418758f6a87308bab3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
