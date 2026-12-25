class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7666/magpie-cli-darwin-arm64"
      sha256 "6efb1b5aeab3e969102a476118624f2ecd19a99672bc4d30af0a99eec48cc06f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7666/magpie-cli-darwin-amd64"
      sha256 "80448f43cc5aeb38286e4b6674c6fa56f3aeb2612dc1907959820ca05baeef15"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7666/magpie-cli-linux-arm64"
      sha256 "1f17febaeeb2cf6d06db24f59ac60ccde451c536362635a5aaf131416507c65c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7666/magpie-cli-linux-amd64"
      sha256 "c945cc7a0175aed174a08dcbaebf911b4c612922ca4ec5a4bb1c148ae2624570"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
