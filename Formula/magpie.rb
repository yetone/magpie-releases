class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7160/magpie-cli-darwin-arm64"
      sha256 "01e9af8811d265d39d069b7a629d9109e36c5aa3b909cc5006fdbf1c45dbaae6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7160/magpie-cli-darwin-amd64"
      sha256 "d42624bef1017c0790cefff001498c825e88f47efc2664f27104a2d9de73bf18"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7160/magpie-cli-linux-arm64"
      sha256 "65f176a13b3d6ac2ebf75fd8f24bffd3589bbe976b189a3a4a85a0aef3cc6751"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7160/magpie-cli-linux-amd64"
      sha256 "fce04655a0c3831add2cbd1a86eb6e9efbafd81ba3e96e780b4d267bb1313f61"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
