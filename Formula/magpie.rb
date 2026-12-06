class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5811/magpie-cli-darwin-arm64"
      sha256 "6e28422ac4305c2653263dbed23a720a6c3e9bf8dbe5aa8f8f45de03672c4d74"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5811/magpie-cli-darwin-amd64"
      sha256 "b149664c7c563b646b9bd651c3e0b154110008785975602335df65b60ed070b1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5811/magpie-cli-linux-arm64"
      sha256 "a7aff4006a8dab821b762a7228a53a3a3200a692ba894897999bcfb1f931524a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5811/magpie-cli-linux-amd64"
      sha256 "bed59d452a7ebd2b447f7e0ac31a7a5ffe8abd3db8c0922818c10409e8633c51"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
