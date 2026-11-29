class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5072/magpie-cli-darwin-arm64"
      sha256 "39ae76bcc66bc21a3803948b0f79e15cafd9f3f9bfaabd83987e44d85cb2a0e9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5072/magpie-cli-darwin-amd64"
      sha256 "01e32764402d6412cd82915f60abd2ce88cd4027d3e21288c88134703758fb48"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5072/magpie-cli-linux-arm64"
      sha256 "8d7b96cfdac86ec09c88e334d78401b880dc719e4ac029d107ab8d3b5df596b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5072/magpie-cli-linux-amd64"
      sha256 "238de56d2afddd13efae76106cf5886ddb941690537acd560e23f564881b57cb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
