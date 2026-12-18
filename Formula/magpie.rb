class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6679/magpie-cli-darwin-arm64"
      sha256 "15b0704f57474a1276ed549de8739f05049eda25ef88cfafa00ba972f8eaec19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6679/magpie-cli-darwin-amd64"
      sha256 "1dee3c71e5e15620212547f657a2430d709df8dff20fc3ccaa95eabf7cef8619"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6679/magpie-cli-linux-arm64"
      sha256 "4d0c33f3929613b9644f61598c59c9ae206b902653a286909e9e86e831d5e930"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6679/magpie-cli-linux-amd64"
      sha256 "a3e4138698cc842d8d42cbb04e5cc164e4b4b904f66c417f1c367a84dc1ad6a7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
