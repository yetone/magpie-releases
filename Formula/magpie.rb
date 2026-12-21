class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6991/magpie-cli-darwin-arm64"
      sha256 "41cc0774bb8b54dae92048b8a032b5dfefc2179945629f9c50af1c2128a60fa0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6991/magpie-cli-darwin-amd64"
      sha256 "42bde6703ed7897f91bea24d253f39ffd2a21b0962fe1bf04bea21ba45e81de6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6991/magpie-cli-linux-arm64"
      sha256 "a4c80ba281090ad219c35ce39a1cce7227dbcb94d17f94c55be0610247d84c2b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6991/magpie-cli-linux-amd64"
      sha256 "eb282732cabeb22e951a5fbfadc7443f94102b90a60317be3a2fe4d0fa090caa"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
