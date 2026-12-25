class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7647/magpie-cli-darwin-arm64"
      sha256 "a8f25c57dc99a213edf77df4c406c434cd9d1fe9059bfca1a27fd2928748d3ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7647/magpie-cli-darwin-amd64"
      sha256 "869bb047e561222df3c4684cea9c469897383bea3c2e4eda9b2383335ef8e5bf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7647/magpie-cli-linux-arm64"
      sha256 "edb5279c8e3e0c7b8e65dd096ed9a3b5b1cdebd8f66560bac1a1264e66df7cd9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7647/magpie-cli-linux-amd64"
      sha256 "a6ce792012f4c5df7a8df9b15a7e744dd38f2797ead680cfd29b039206c72254"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
