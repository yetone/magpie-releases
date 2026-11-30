class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5230/magpie-cli-darwin-arm64"
      sha256 "169bb48bd23b43797d7e4f123ba74370b703d71886525d6e6a50475053025418"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5230/magpie-cli-darwin-amd64"
      sha256 "eb0cf816c9c33628701fca82a37ae67c2b72d1e6e9ee3a21de691446728812b9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5230/magpie-cli-linux-arm64"
      sha256 "13b1aff2ef684614af6638cd9d48c0a54c498b005df34f6759bf602c7c8211fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5230/magpie-cli-linux-amd64"
      sha256 "fb1f439994a23ed90335bab9ba1ad5e4039583a57d4b8186cfb1a2ab5e744dbe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
