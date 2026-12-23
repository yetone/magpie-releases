class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7245/magpie-cli-darwin-arm64"
      sha256 "c3529b6e4b67c022ed4a42d31c067c09d9a9734fbd50136c37a7724aeffbf211"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7245/magpie-cli-darwin-amd64"
      sha256 "aa1e14bf04468a8fde35e44e1c535d616fea38f2bbd18aaf53f8de3a881e382f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7245/magpie-cli-linux-arm64"
      sha256 "4d85ad6f4ca29aa6ae47f3cd0022fe59a0e8ea7d8016329a5320b041e320dae9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7245/magpie-cli-linux-amd64"
      sha256 "7ffd97f4f5f27c48bc668d55f920817cd3c59e0e5b9a9ae787a9d7a4fb322fa0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
