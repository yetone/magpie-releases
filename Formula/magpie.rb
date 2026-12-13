class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6399/magpie-cli-darwin-arm64"
      sha256 "f7f64f59f4c87f9e8840461c94b8f454e390472a779652186cef91ac1d3c7765"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6399/magpie-cli-darwin-amd64"
      sha256 "07a7ffc58e43b2f605efcede2944b38ae03a8aa560026730b940d0030ffc4fb5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6399/magpie-cli-linux-arm64"
      sha256 "4cc1ca562d3efbb78787136361f6cbf98d396d21eff24b476fb126d7d1d98d68"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6399/magpie-cli-linux-amd64"
      sha256 "b73beb327737c9955c72e159469f0f9d692cf7cb7da75263e2c4e7c4fe9d2138"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
