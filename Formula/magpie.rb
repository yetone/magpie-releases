class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8019/magpie-cli-darwin-arm64"
      sha256 "867918e8b8c26c2f8630aa8c8d9b501e51cc972642bb9f34579cf76c544dd285"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8019/magpie-cli-darwin-amd64"
      sha256 "ed906ff784b995206aa2db78135e20c8af24517aef704829d09f29a0624b8060"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8019/magpie-cli-linux-arm64"
      sha256 "74be127a041898f9efa77d74beca6a6c4ad5723b15b90f7be8f8cffb8c0279e5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8019/magpie-cli-linux-amd64"
      sha256 "ed7dff00eb9e301c1c6824cf8b1e83c1fc07b4d9cda033341f92c140a51b6d7a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
