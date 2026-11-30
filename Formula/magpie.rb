class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5166/magpie-cli-darwin-arm64"
      sha256 "1e43943baf96e7bcbb82008d177f0aa0c0a28749f1f578415d733f59e631c7e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5166/magpie-cli-darwin-amd64"
      sha256 "5352540dd61f0d87315d544ba1ae6382e37e4f21a78c8c3fbd603f651fb55460"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5166/magpie-cli-linux-arm64"
      sha256 "9f732f95997b30eeb60bf8f943ad8c083c3e128bdd1d0a5fc577ae3931b4909f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5166/magpie-cli-linux-amd64"
      sha256 "f4e47e8ec0ed91dffac2246cc73760bd3da2458ab632d65af475270cc980e52b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
