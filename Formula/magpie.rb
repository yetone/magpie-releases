class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7999/magpie-cli-darwin-arm64"
      sha256 "dc77509bb6d41eddbd3d5e1d45c24ec944805fc8ed62df60a84f8e8648a62c61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7999/magpie-cli-darwin-amd64"
      sha256 "cd30ee1fee2e664a5bb273c02cfe00b636b36cb60a957ad2ba403fa0881bd1aa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7999/magpie-cli-linux-arm64"
      sha256 "d36fc8b0f20b3af9563ccf59b1d1ed17e0f9a57482ae7cfe85a9163075ed1dde"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7999/magpie-cli-linux-amd64"
      sha256 "faa4e95661a5953118ef7e9bf9076a5bf7a0e1b16ab44d54785d321eb25ab145"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
