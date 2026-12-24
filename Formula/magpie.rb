class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7388/magpie-cli-darwin-arm64"
      sha256 "94b07189551ec2d6bf6beac6b561b81e4ff147440abdf2d5d8ffb235cf908eb2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7388/magpie-cli-darwin-amd64"
      sha256 "94fb5563c18004ae4cd2af32490d9af23cafe081cddfac5c1f1ed43b6fc85945"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7388/magpie-cli-linux-arm64"
      sha256 "76e3146fdcf7f75026ac559910896787e59226dc022e616e8633bb168213463c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7388/magpie-cli-linux-amd64"
      sha256 "801db0e8c1c55b21b780859e901cca95f8697c6c4b9f63bec02200ecb2cbf10e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
