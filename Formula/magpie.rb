class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5178/magpie-cli-darwin-arm64"
      sha256 "6e9d50ea2f3432ceadae41182504f5deeb9b7cbe91a246403a3345d3bc045b37"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5178/magpie-cli-darwin-amd64"
      sha256 "edf8b3589b39304142ee70d35fe75db8e7ff73aa7381404e68ad0f19a0d50d70"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5178/magpie-cli-linux-arm64"
      sha256 "3c07d0d13402e817cd8c02dbe40cd2c22d064f7bf1d77e494ab2e23a19b4b6ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5178/magpie-cli-linux-amd64"
      sha256 "9fbbefe45764caf5896af14b5bd0364ae1ef29a1301859e479159535e5b162f9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
