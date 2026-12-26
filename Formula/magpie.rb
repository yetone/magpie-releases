class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7742/magpie-cli-darwin-arm64"
      sha256 "22b4221e2661d4f37407d863c99bed45204d5d872c563e1fb72d4c0c1e152ce8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7742/magpie-cli-darwin-amd64"
      sha256 "1cb34c6e460035bdc45535a72b4bc1e5dff8c0b9458b4ad68f4e6c11d5df905c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7742/magpie-cli-linux-arm64"
      sha256 "fa8862ca36fb238538d0ad6a337eb78974748a23090403888e660a3d92eb2f56"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7742/magpie-cli-linux-amd64"
      sha256 "e50622e53ab24409786f2ca7a14125ad8d7473357781662c94a84b65b344d2ba"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
