class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6154/magpie-cli-darwin-arm64"
      sha256 "13a24f7cb95eeb15ce923e3727bc23c615570c5235db0dcff43b4775a2f0c7f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6154/magpie-cli-darwin-amd64"
      sha256 "ae47077304afeed80224e85fec661088cee761fdeef98d29442b213fbe3951aa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6154/magpie-cli-linux-arm64"
      sha256 "1def3be55fc9794d68f42698e38f82f0046c066126624a9d5f59f74732225361"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6154/magpie-cli-linux-amd64"
      sha256 "7a4ade5b628cde2a67e6f03d5c462c949de7383a33e5d7f82916dfb665e77e32"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
