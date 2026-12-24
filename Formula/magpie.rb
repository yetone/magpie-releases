class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7346/magpie-cli-darwin-arm64"
      sha256 "1b620f98dcdafe71cc6e7b891214800b8c12e996c95e9115021b75355a23509a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7346/magpie-cli-darwin-amd64"
      sha256 "ca98aa079ecc62fb218756b575cf1b8d0377c182d04d74b8d94308b9dcd5284d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7346/magpie-cli-linux-arm64"
      sha256 "2dd99976afc0389f7c51910db3b30252742b0fc1fc7822edea14fed5cece15a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7346/magpie-cli-linux-amd64"
      sha256 "e936fb7be1bd9c052af8a274865626e1137266142a0987687f72e3edbe779f27"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
