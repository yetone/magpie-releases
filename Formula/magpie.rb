class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5187/magpie-cli-darwin-arm64"
      sha256 "5596ce4040365353384e81698f0fec3b0c892c75f0b1286ef7bae8bafc715592"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5187/magpie-cli-darwin-amd64"
      sha256 "758c7c9eb67d6fe1411160d37a231d74792320ba90a0fbcca319696407d9a38f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5187/magpie-cli-linux-arm64"
      sha256 "32481c546b1f8da45c362bd4456c77dd9280cf2f840182f2674a67f521a73f5c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5187/magpie-cli-linux-amd64"
      sha256 "8622d9e27ee92e0bec749166195563b332424e03a74f249b41da8adf13765c46"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
