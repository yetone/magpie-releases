class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7481/magpie-cli-darwin-arm64"
      sha256 "baa727405eaff791670ac0a24a7de473b8d4efd24ff61b09dba3c4bce41fe8e5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7481/magpie-cli-darwin-amd64"
      sha256 "a2f287976a7523f5ebae910d79c559a57ec9116209e0ee78d6fd9c95f7cc32cb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7481/magpie-cli-linux-arm64"
      sha256 "31dbbcb81e1035c3328b3929f53093512ca60a18c2bdf9da1706552221a9bd63"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7481/magpie-cli-linux-amd64"
      sha256 "28f0ca59c603326ad3817f97a1c12fb9a80ae5a4cd326f240ace23999ea41bbd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
