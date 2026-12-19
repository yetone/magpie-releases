class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6713/magpie-cli-darwin-arm64"
      sha256 "8fd89db00f99b748705a31d68681365fc3329c300957eb110ebf0b2dbdbd4190"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6713/magpie-cli-darwin-amd64"
      sha256 "f0db090d5355621261dedfc3e19a771da6297a8751c4cdc550e74ff9e2ef644a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6713/magpie-cli-linux-arm64"
      sha256 "8ffd58a9a0a89ffb15928dc488746370698bef60a65c5de8908c0230bbefefec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6713/magpie-cli-linux-amd64"
      sha256 "571e3bb1b2d603544ef93103f1b0862835bbdaaf3d7a0ed02a5491bc3f29d984"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
