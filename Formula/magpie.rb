class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6172/magpie-cli-darwin-arm64"
      sha256 "a9bf8cbb86c91b72394f5f0f02cb1d5cce3878bf16f06863c47563624d6056fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6172/magpie-cli-darwin-amd64"
      sha256 "71dc2cfb5a498faa7868c0eb6557a1bbbceb201d42a8947da3c93492d4b16519"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6172/magpie-cli-linux-arm64"
      sha256 "6e380ad912fc1ac984e148145dc6c2469064a6429e44ec3bf33279356b2cfd0b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6172/magpie-cli-linux-amd64"
      sha256 "c5bbe71b2d3d402c9e80f94eca43231439231f462e1ebc87ac43c99b52c1fd25"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
