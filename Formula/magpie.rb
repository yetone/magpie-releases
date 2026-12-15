class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6582/magpie-cli-darwin-arm64"
      sha256 "408f68812073a5b36e5efaca9f9631adf4fdd200ac0493c11b3205e2ad17c8c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6582/magpie-cli-darwin-amd64"
      sha256 "ef0fa14639cadaf3c59be1969e919d65d1a2894acea9f1cf80777fbdd1f036ef"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6582/magpie-cli-linux-arm64"
      sha256 "d960023e010552f8ca68add8c8812e57079ab680210c4b539c6c65727ad53154"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6582/magpie-cli-linux-amd64"
      sha256 "babfa148a410ec977b91b191eecfd119fd43f088657da0f5259cdacb959e8160"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
