class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7478/magpie-cli-darwin-arm64"
      sha256 "96893c355a9cf1cd373e54083f36e7ec5d525c2ec4e25177dd8a7c3944a9f916"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7478/magpie-cli-darwin-amd64"
      sha256 "965ee2e83c5ee1cb7acf3a183c3dcf21e4c8fa97f513c1376aeeabdd1bf41844"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7478/magpie-cli-linux-arm64"
      sha256 "60f046a1f339ddd54e0e5cbc16782f02594dba4444595c05fc2f77d192f6f5f7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7478/magpie-cli-linux-amd64"
      sha256 "221861a8b326968d37c1381027d99a75a17209c478afe619bc14c4ccf09e15b4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
