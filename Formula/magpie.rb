class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7128/magpie-cli-darwin-arm64"
      sha256 "ea930edb7891a0c87d7dc862aa80cf4712343ae127e7868f693a1923b257e9e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7128/magpie-cli-darwin-amd64"
      sha256 "30a3df92c16478bd0e6b116558b5150b1c6bf9ec29d28cca3439eef841ef384f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7128/magpie-cli-linux-arm64"
      sha256 "3fbd89d47c93624275f04f25126c423893b927d08df1cb9d6b1b5198c5485187"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7128/magpie-cli-linux-amd64"
      sha256 "e04b26fa5065649026718c84e9df18e5b4d2766cb07084ce20c8b3596a18aeb0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
