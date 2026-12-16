class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6619/magpie-cli-darwin-arm64"
      sha256 "4702eb26fbd10587f7b416e37b283207246a8fffc576ceda32bd06e4b4b8225f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6619/magpie-cli-darwin-amd64"
      sha256 "ab5ef1da6a62a61b6ea5646ec9065a715dc401c866a7d1f87b57a1a3da0ecd08"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6619/magpie-cli-linux-arm64"
      sha256 "0655c30d650b5cb2ae0e74b897190fb471af6e7a458b9b5383c1910bbd297e9b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6619/magpie-cli-linux-amd64"
      sha256 "811f37f6b39f58cfb314d551fe2130547d237b7602b0e37c0f4ca9202e0576b5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
