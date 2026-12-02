class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5415/magpie-cli-darwin-arm64"
      sha256 "76f702b12665b32fdbdb852ed8dbde439465fc4462dbc47b3e558d30600e401e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5415/magpie-cli-darwin-amd64"
      sha256 "3f20fca84f5a5517bb3a8dd666622a1f50f96e873c18f6f26905dd704f1b536e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5415/magpie-cli-linux-arm64"
      sha256 "7725a074692495c90c4a0172f51a2f5fad503f20416214ce6f9d9395271b28fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5415/magpie-cli-linux-amd64"
      sha256 "686e6f261ef4906479fa96a74f5d27708433812fdcc5e0a1068a5d2a4ac42ee7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
