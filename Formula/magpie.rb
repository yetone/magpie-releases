class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7032/magpie-cli-darwin-arm64"
      sha256 "692c6e6d17e03ca9c254bbd4a67371de58f08fd25089d811eb9fa837fdee0291"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7032/magpie-cli-darwin-amd64"
      sha256 "d8db90f786fcde5b766d7ff0aab88784b394ea47047440d3a03c66f88d707e55"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7032/magpie-cli-linux-arm64"
      sha256 "c91bebd6fd977d1d5901d30b2c1cd8c5c15c46cd8d774d117c56f0e24ba84945"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7032/magpie-cli-linux-amd64"
      sha256 "01f6c1e8b7023faf857b8f372c66e1f8c661d9947bd0db825184b458134ed72c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
