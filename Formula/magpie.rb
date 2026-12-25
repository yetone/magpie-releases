class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7673/magpie-cli-darwin-arm64"
      sha256 "684c3119f7eae18730517677a20931f2e80ec5d19eeee2dd0d7bf91af02b02ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7673/magpie-cli-darwin-amd64"
      sha256 "cf9273b531b3f9e3ca3a8d0d8b0f4833992f617d6c95c440a2bd962bd8f7b6eb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7673/magpie-cli-linux-arm64"
      sha256 "55741c26dc94cbe9d313b14e521c74b6d0121e363aa8e18bcca12c0bdf7838e0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7673/magpie-cli-linux-amd64"
      sha256 "9b7648544970c3f072a32ffcfe258e9cb876ef769f19f719841cbf58aa24057c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
