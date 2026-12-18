class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6693/magpie-cli-darwin-arm64"
      sha256 "e45840f1c9efce47d6cb3f93760b308cee24b30ec8316264d9e2563400070798"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6693/magpie-cli-darwin-amd64"
      sha256 "beec2d038b67997fcb15dedbed96bd26f6c1bfc43370ccccfade530839d060cc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6693/magpie-cli-linux-arm64"
      sha256 "c56d15cd29d2158074567209b0aa34ce55c9339da3c0002eddf57b9ef3e8e67f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6693/magpie-cli-linux-amd64"
      sha256 "2980d7c82b306e20187c61e99e7e1a8a2a1ba6fa1db6f373a674ac964f61193e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
