class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5385/magpie-cli-darwin-arm64"
      sha256 "2d9dac084baba208634b9725c34eba3a8308aaf81f5aee0063a3d81b09f4844d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5385/magpie-cli-darwin-amd64"
      sha256 "e794148e412fa2c52ccab9ff59c664311ea5efe9e303f7a183bd871d70e9f14e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5385/magpie-cli-linux-arm64"
      sha256 "ba4c7a222f22f32ccc1d788eb3ee6a6a92a684b6efa6cdae31c67f08683b73a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5385/magpie-cli-linux-amd64"
      sha256 "2d7a6035bd0da15997e0cdb5eb38088bed243a02adf10270d4d302ed8b1f9294"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
