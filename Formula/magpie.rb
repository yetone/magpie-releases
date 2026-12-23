class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7145/magpie-cli-darwin-arm64"
      sha256 "8fa6851730823f927dcdd1fc282fe45f5b6f4fbf891681b805781fe80b308eed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7145/magpie-cli-darwin-amd64"
      sha256 "c142681fe8ce90086c7fbc4d753f40dedea3258a4a85fabd38e8cee5001585ea"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7145/magpie-cli-linux-arm64"
      sha256 "2919c704693df805156263f4a43c37e2f7e67b86d44e1fa9ab3bcfff2a74e8fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7145/magpie-cli-linux-amd64"
      sha256 "c1d82a6a0942adea9e455b242f7009a3a88bc4722f4ba652d9e6c4cacfc13553"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
