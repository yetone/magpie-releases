class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6093/magpie-cli-darwin-arm64"
      sha256 "14fb7064c569fb165753f4f90fb9a53b60addbab13dec2469ad5f36a170c14bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6093/magpie-cli-darwin-amd64"
      sha256 "98b5640f5b6e3a1fcc279fe708b4cf285ad5944af9d07d8d6cb545fa9e1d5021"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6093/magpie-cli-linux-arm64"
      sha256 "3347a5e8273a77e293c6fd89080ce28f1898a6e331a773840b79f214553d7556"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6093/magpie-cli-linux-amd64"
      sha256 "794cef87f475dfef1e903386e4555ae1c101ce38ee3d2845055e0fe1d0410d53"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
