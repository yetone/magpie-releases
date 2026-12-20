class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6889/magpie-cli-darwin-arm64"
      sha256 "9c7a02a4b67b35441884808834b11abd068aa0b1139867860e2c1eff75783fb6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6889/magpie-cli-darwin-amd64"
      sha256 "176c75e9dd482817f72413e7b296356f4726dac3f362d1a487864ad75416e347"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6889/magpie-cli-linux-arm64"
      sha256 "abbaad25129707c5995fd5eadaba40f703680a4931f7b5fc0d8cc2d156c0bc71"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6889/magpie-cli-linux-amd64"
      sha256 "c609cbdb76608ed956e897d72aff8b1b117f7ddae2fdadb5d8cbd5fced8a5af9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
