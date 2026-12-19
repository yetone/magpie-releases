class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6729/magpie-cli-darwin-arm64"
      sha256 "79abc81aa6fb2112f26830d95dd728434b20e78b6c6d9ed9d21aa7ed85d6fee0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6729/magpie-cli-darwin-amd64"
      sha256 "e40a34695c8ce5ef6cff289ec5b81f345cf550e79bc13ff2dfeaef3d851fa296"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6729/magpie-cli-linux-arm64"
      sha256 "f214a84f5e5dbd0e611afa3986dc215b4525a0cd48726dd2ff99a9b5a1252d75"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6729/magpie-cli-linux-amd64"
      sha256 "575edbb14591b964fcacf8a1171d70c2353c1e51a470d5b6f2070ac374afc285"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
