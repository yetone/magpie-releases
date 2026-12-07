class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5861/magpie-cli-darwin-arm64"
      sha256 "7bdd39ca16f6d2e718d9eb232df7909e3fae28a9a1db1986a0f606318f340dea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5861/magpie-cli-darwin-amd64"
      sha256 "6bbf1183b8b95bec735980f50b2613f1a699da535e9f2a6c54c8daa171d7a42b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5861/magpie-cli-linux-arm64"
      sha256 "1058c7346a4e271cc27d5fc1ac7c7e946891122c6f50d2eb4f21031d81166b8b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5861/magpie-cli-linux-amd64"
      sha256 "fa80c4309836092bff71e5054649b68a897534e07479ab8dfb4a469cc29d53cf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
