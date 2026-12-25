class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7659/magpie-cli-darwin-arm64"
      sha256 "1f872983106d9817575359f9a9d3c2bc707a1a94970f6d3510115de240668027"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7659/magpie-cli-darwin-amd64"
      sha256 "05f44771040e10fecc29b033564451ab10b46349771f31bace7f256bc58f6a99"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7659/magpie-cli-linux-arm64"
      sha256 "912bbc1b6f69a032f8813e06399831a659ff4a30332c53cced758d73d8fb4db4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7659/magpie-cli-linux-amd64"
      sha256 "a6f22c75b9d78032eff2ab0ccdf55f842315543a30d6f82d6a2bce667b541026"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
