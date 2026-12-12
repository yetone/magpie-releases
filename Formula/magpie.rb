class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6328/magpie-cli-darwin-arm64"
      sha256 "e07e01ed94e4af84113f257f497cfb44e1d6bf06cd55755af1d208f1fa80350c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6328/magpie-cli-darwin-amd64"
      sha256 "4ca7aa3cc0cb927eded34554bcfb754399306adfe2075d32fe9eb2422445d57c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6328/magpie-cli-linux-arm64"
      sha256 "4b52f421690414321b948f2c1f5c9339612e297431059aaaa87ef29cbfaa02fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6328/magpie-cli-linux-amd64"
      sha256 "6ebedbb3d2f172316657cfcaa4b19a03f398286c8d976513bd1a2544654709fb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
