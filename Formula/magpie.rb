class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5607/magpie-cli-darwin-arm64"
      sha256 "25a42105029367052f96b574f574525ec19f9f81e5f273b428c87550c7c9e1ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5607/magpie-cli-darwin-amd64"
      sha256 "80a35ba2704c182838ec3de18bf3f268b68027dcb3d2a303cad4dcbe1e57c401"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5607/magpie-cli-linux-arm64"
      sha256 "c232b42ec0b9dec05cf8c1cbb1bf848fa566141ded298e6e457fb7d9626db2ee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5607/magpie-cli-linux-amd64"
      sha256 "d599eb6243c90b9e3ff3540a84ad16f18bd13fb1595c268a6d24e36d45b199ce"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
