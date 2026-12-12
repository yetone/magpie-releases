class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6337/magpie-cli-darwin-arm64"
      sha256 "8e47f101b8557a87176be25dfa8c4beb224b40ae2e8a5022fa0fbead9acb07c9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6337/magpie-cli-darwin-amd64"
      sha256 "5975b4e06bfc007552ce4fa8776e24903c6299a3aaab504b96458a54637a7f1f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6337/magpie-cli-linux-arm64"
      sha256 "f93a19fb16c54f29316965d1bc285f46260e4d817af1d1d2f08b5957f89afa65"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6337/magpie-cli-linux-amd64"
      sha256 "0461e0ac42273c80e6efc30f6b06fa669dc2fd73fde3fb9955b04a03386c9905"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
