class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5233/magpie-cli-darwin-arm64"
      sha256 "0389cc306f0cc456efdaa55d0a1d806d6b5b2ac1fef129e1ff0c79ba912b8cfb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5233/magpie-cli-darwin-amd64"
      sha256 "14067fe6a8414ee52d118e6755c0f3eef7341469cdbbfdfde9c9dd3c72735870"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5233/magpie-cli-linux-arm64"
      sha256 "faff66e8b77cb479e23a1e0a3704f8eb27cf8b8368ca8963e1d1eb04f8db1b30"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5233/magpie-cli-linux-amd64"
      sha256 "032640951587df73ebddcde23d55f1ed4a24ba2fb3ab59a9f923cb4998de97c1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
