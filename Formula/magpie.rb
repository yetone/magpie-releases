class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7634/magpie-cli-darwin-arm64"
      sha256 "3230aee7da5b949ce1d080d13d6057a67eac1466c7101ae3e31a635f7bf4e7df"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7634/magpie-cli-darwin-amd64"
      sha256 "fbbea3f7e2f1fc5155bbc13a6deab9e6d52f92020115e1b53d3780833a46b4e2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7634/magpie-cli-linux-arm64"
      sha256 "9a78b5186532b70d4b14a8d90648048817cb6bdab9afd248df7351abb14da7ee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7634/magpie-cli-linux-amd64"
      sha256 "47b5cb673ab495f2b4fbae91a4cc699cb04ac6d2d00f6706074e7d00b4945116"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
