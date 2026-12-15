class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6552/magpie-cli-darwin-arm64"
      sha256 "19ac20ecad7a51c86d7bdc10e9825880a3c6e76c1b5ab040f908787f85e3cc83"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6552/magpie-cli-darwin-amd64"
      sha256 "a2ffe335a568247059a20af6eab9773626f205a7ac5ac8047ddceaf7080a093e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6552/magpie-cli-linux-arm64"
      sha256 "c0d79f5a9b872fa7482d85e18d5e4f43e6bb18e0526acb84276bb1dbec137fe3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6552/magpie-cli-linux-amd64"
      sha256 "f974d40a63e32373e4ffd566f4d595c226cfa2346a30f063fbb8c7ca5aca7137"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
