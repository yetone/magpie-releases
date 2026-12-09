class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6000/magpie-cli-darwin-arm64"
      sha256 "d9356e9abb02c4263d746ab04e60dba3643fb05c3141b439b1f98cc5364b7d31"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6000/magpie-cli-darwin-amd64"
      sha256 "e1d88dc0410bb7da5898c4050a140f64338cd3366648d4b1b7cb277684deefb1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6000/magpie-cli-linux-arm64"
      sha256 "7753a923509e3e332e92a5d9e37a0943e4af0b83df7fa1fef5e71ecf824c02ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6000/magpie-cli-linux-amd64"
      sha256 "829562bad4b1c4bf17334976ca7150e275b018a1ef9720d09a6a4cd892e729ab"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
