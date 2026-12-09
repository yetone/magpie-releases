class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6041/magpie-cli-darwin-arm64"
      sha256 "98f54114333a68b74f52309e582ef6d7d621cd79f4242d97af7b738a5176b9c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6041/magpie-cli-darwin-amd64"
      sha256 "e8efe5da479b70a65856b8a2b7df8daf8470f38da50e4d4035016a0b7426c5a6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6041/magpie-cli-linux-arm64"
      sha256 "af26f37f7b633ceb65f7fbca8a3cee9a6ce8c8691594428b869534dbee3c7bb6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6041/magpie-cli-linux-amd64"
      sha256 "efe51407f0452873463010a5acf0532fc25e192102e922bfa0cceca126bf3306"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
