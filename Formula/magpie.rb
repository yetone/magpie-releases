class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7093/magpie-cli-darwin-arm64"
      sha256 "ebac45a9c5a7bdf50d13589680f0929b805ea4e12881a9b78e0431ba94466975"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7093/magpie-cli-darwin-amd64"
      sha256 "233da67ee0f1bb479a4bbdb40d3c8c1ad8aa6dde819474cbb937bd64000969a9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7093/magpie-cli-linux-arm64"
      sha256 "2a576a402e1c1e45bcb44c49c55055d179e01cb6c810509b4d2ad94b295e9bab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7093/magpie-cli-linux-amd64"
      sha256 "122b7a5792c128fef7c5ca47762440e08593bdb5fa8e1a93b70e71de764b836d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
