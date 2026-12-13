class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6401/magpie-cli-darwin-arm64"
      sha256 "5f6f0c5a2b5fdd59449cd6a445d20e71907b9c54ad4b7eb82c297ff87b5384f4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6401/magpie-cli-darwin-amd64"
      sha256 "b71074bb1930b270ee602b1c8c32ccc16384f0b649fad136328c125c75190597"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6401/magpie-cli-linux-arm64"
      sha256 "434bff170253fa7d41e1ec90bf3b0a6f404e724ff78ad85e44803ea96d9626be"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6401/magpie-cli-linux-amd64"
      sha256 "21d3d86557d53fdf277c0d8db5d3f1d9bf5cc1f2114d6cb19a372eef164786fd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
