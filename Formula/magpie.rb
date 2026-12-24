class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7541/magpie-cli-darwin-arm64"
      sha256 "e6f8e1fb36e9094000a2fd9391bcfb9e6ca855cf6b30a30a1b150c10c28ec4c3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7541/magpie-cli-darwin-amd64"
      sha256 "65daa316b3aa9caab5adadbe558560eac5ed42d373197619f92e1244b445db8d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7541/magpie-cli-linux-arm64"
      sha256 "75efab9f6f25e7f5ab359dcfd31f36b05a2291898a993e74ae72c0206ecc1fd3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7541/magpie-cli-linux-amd64"
      sha256 "e4cd5fb75f0b22a5433528f178f98bccc2a36b19b53eeed0e8c7fbe4165ecdee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
