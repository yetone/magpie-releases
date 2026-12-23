class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7182/magpie-cli-darwin-arm64"
      sha256 "64c7b1c966dcbdce71bb0a6c5a90b2233838a410e07c6b6423aa467f8350ef77"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7182/magpie-cli-darwin-amd64"
      sha256 "fb1a19d7f237c6ab7e5c0d1d83959290265c8436387b4c244dfd113252a6fe8b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7182/magpie-cli-linux-arm64"
      sha256 "259022fd9e1095eaf34e1789a5f16e09bd7b1308db48692798292386f8ec1f6c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7182/magpie-cli-linux-amd64"
      sha256 "8cef594dbdf576a994669e22aeb34a2b3309352b89330f026b57dfc4be5a9618"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
