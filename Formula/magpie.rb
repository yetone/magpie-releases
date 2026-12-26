class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7756/magpie-cli-darwin-arm64"
      sha256 "2a0bd90daec4681c8ad9598de45a8faa96c1e4cd6b8bd457ad9ae57a7c01d568"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7756/magpie-cli-darwin-amd64"
      sha256 "715eb97ffe031b56503ae95d8d81d7211f125ba902a13dc9b6c154c4f58c752a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7756/magpie-cli-linux-arm64"
      sha256 "fb1242e2b68e2e76ca91b295cb60b263f5ff0c58b912893b7397360b04a5e3c2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7756/magpie-cli-linux-amd64"
      sha256 "62d33d88a923c47f396b88638ead895d1f30e73d27abaabe2de92535c29daf30"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
