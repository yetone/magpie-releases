class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5130/magpie-cli-darwin-arm64"
      sha256 "3cb8bfd65dde7c3a3480a72aa576dfefef164723a8358182c25a6578f7f29fbc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5130/magpie-cli-darwin-amd64"
      sha256 "feec45ac3a8140cba3742b39dd41bee2daecfd600d6bf7bf519396efd614835f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5130/magpie-cli-linux-arm64"
      sha256 "d6718339deaa44932c1cd77de159caeefa89b5ca9474c9771a15882600728b42"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5130/magpie-cli-linux-amd64"
      sha256 "ada6f5dd306ffd0caaad3ca826477afd088739d732b06bd3df48114b1009a221"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
