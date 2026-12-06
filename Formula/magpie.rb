class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5860/magpie-cli-darwin-arm64"
      sha256 "cb134f0e72510fc413c44493f492eb5dac2d09613c08d52019e23f18aec5842b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5860/magpie-cli-darwin-amd64"
      sha256 "ae775d5b853fa8bb37a50411f96375e010d4b4c736d2eefaf17172c310919a11"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5860/magpie-cli-linux-arm64"
      sha256 "eb3fc34cf3c3ea7b82e6588b18c5a3f02c0667aad717d90bf89685c1d1840314"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5860/magpie-cli-linux-amd64"
      sha256 "999a4435fc3e3993cca72d65ffa5af45fef77cdcbb05b5a8c3925b45da70cde1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
