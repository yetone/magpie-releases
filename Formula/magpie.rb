class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7544/magpie-cli-darwin-arm64"
      sha256 "d314dad22aa2e3b4707067eaf46c18d916e1826f7dafa01439c8177659bd29f3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7544/magpie-cli-darwin-amd64"
      sha256 "fb58b45d20e8e455f603a9c0770efa4e051a047ae71c2d68097dd69519210eed"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7544/magpie-cli-linux-arm64"
      sha256 "212fbbbd656ecd2edfa2420943a6c3dbd856f6587582f3854f2142fe44eb916d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7544/magpie-cli-linux-amd64"
      sha256 "70c844028e5a5b3d5980acd2f33282090f5c189f7845002ed937299c828baa70"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
