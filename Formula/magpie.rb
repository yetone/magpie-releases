class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5819/magpie-cli-darwin-arm64"
      sha256 "df0deec748e3d5e2575aefa180fca2d91be1037b702e76cb154c961d19b39457"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5819/magpie-cli-darwin-amd64"
      sha256 "80dd44c635542ca2dc3fd45df227aada39c5735c5a913e24fe508f9bfd91b354"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5819/magpie-cli-linux-arm64"
      sha256 "a8b373cc389ee1e6ce82ae0332131dd69a34a0cab6bacc1793c52a15f99f5e1a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5819/magpie-cli-linux-amd64"
      sha256 "4e918d0ba42d3e8c6d428273659f85073065bbf5296da5fb4917e46b1340b9ee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
