class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7149/magpie-cli-darwin-arm64"
      sha256 "a4ada4adb0ac00b5ab2924b09480904ec77351abce9a50f1ec9bb413374983fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7149/magpie-cli-darwin-amd64"
      sha256 "1708c912242ed7b038aaee393cd77c72d706bbdf714e0d2a5113014cfa172da3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7149/magpie-cli-linux-arm64"
      sha256 "eefef1a248c83c5cee86be115564c1bf6446cc3582dc5abf160e2746f5c28d5b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7149/magpie-cli-linux-amd64"
      sha256 "1b5fa24250fe3e929d49a6fde478b051d44ce233c459b71e38e24211af0a6e67"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
