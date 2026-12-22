class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7109/magpie-cli-darwin-arm64"
      sha256 "0685f9ac83aa5d5ec0adeaa794e2a416a016b3aef724774791142a3db587fa2f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7109/magpie-cli-darwin-amd64"
      sha256 "0d831a19dbb2927c3402b59db59022e5d5ab577966030520eb00b4a5e357ed2c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7109/magpie-cli-linux-arm64"
      sha256 "fe9162b04452be2535f9da3745212a9d6c5b8e074e602cb9c41072e21639f651"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7109/magpie-cli-linux-amd64"
      sha256 "855f20748ae3315ada999fb421b6feaebc683204596838b8547a26cf4166c61f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
