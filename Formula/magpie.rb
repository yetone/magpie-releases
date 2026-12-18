class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6668/magpie-cli-darwin-arm64"
      sha256 "b6d849705c4488bc0fcf6268c1ad71253e84ac133c0fd5aae7012a467166d9ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6668/magpie-cli-darwin-amd64"
      sha256 "e13d32731c458bb132ea915d6cdc78a431b5d09e7b3d324ce86f8e7f67f61cb4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6668/magpie-cli-linux-arm64"
      sha256 "7ce69cd2e8c2088b3fc0b2f57bd4edeef1c254be836f2ed16d32a7783b899991"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6668/magpie-cli-linux-amd64"
      sha256 "9474dd8f621ba66828e9d7d674f255122653f943cf239ab1edd015009f82a18b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
