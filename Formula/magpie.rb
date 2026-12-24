class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7342/magpie-cli-darwin-arm64"
      sha256 "7a15d6772d9a811cbb4cd83625c830394836942c12aa41475d93026e3e04f930"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7342/magpie-cli-darwin-amd64"
      sha256 "783d2755cc360310c6ec988dec3af2b11be244bf35b59f7871315f02c013cff4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7342/magpie-cli-linux-arm64"
      sha256 "010399a32a0f51563c3b0d4413766ef094f9208e7990211e7a70c40bbf4e0f17"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7342/magpie-cli-linux-amd64"
      sha256 "b106476cc5008c126044054f782bb52bd784b71cd2e4d3747d03e0bd6fec6696"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
