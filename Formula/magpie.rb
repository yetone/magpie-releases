class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8023/magpie-cli-darwin-arm64"
      sha256 "27a7d86312028e2e57e6682aa2e6b973a8a48b67362807f3416a2b9d039f26b9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8023/magpie-cli-darwin-amd64"
      sha256 "f20c942dbc2d3ea28116e15fd5bdf92730fe47b4bf532eb1fb6618fe1d1e3343"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8023/magpie-cli-linux-arm64"
      sha256 "577ea59fca351b412888bd1fdbcd8cdefc3a3063a02595e8e1014bbbb8c66368"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8023/magpie-cli-linux-amd64"
      sha256 "222c1c04e788b9b044321309007763b2b95637c1ebedd66aede8dcbed7b2069f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
