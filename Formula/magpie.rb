class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7633/magpie-cli-darwin-arm64"
      sha256 "fc5ffd7e3f4cbb62a8741491f7c7c23c704cd9d38aebae4f18ed4a1ee92f11fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7633/magpie-cli-darwin-amd64"
      sha256 "2c2873a68d282382978da43e63f9889b70676026da90c31418469ef5c7c2077d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7633/magpie-cli-linux-arm64"
      sha256 "c146f39b6b47881d7a29a720f8355eeaa83337fe7fbbde8704d544704cca44f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7633/magpie-cli-linux-amd64"
      sha256 "4f68c165fe455892186b645fae81e467dc9910cf0fb3035121a46338ff54d2cb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
