class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5375/magpie-cli-darwin-arm64"
      sha256 "c453dfa9ef1b5e84c4b04ee8128ca3e9e65d00e9175382688abf7d0e0966889e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5375/magpie-cli-darwin-amd64"
      sha256 "55a6cebd24bab646d34b41def6daa57a6d6d21fa3ffab1e66516012641ae4430"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5375/magpie-cli-linux-arm64"
      sha256 "b72c29a61f36c199db7462db7e047a2faf3c3bd1aab18f307d73482b6cdbef57"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5375/magpie-cli-linux-amd64"
      sha256 "434a1783fee88e3b0a4ca2b6aa818d25927990224327bed118a826e0a8cf14da"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
