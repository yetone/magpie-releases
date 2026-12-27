class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7809/magpie-cli-darwin-arm64"
      sha256 "7a8e547d9accde806e7d8f5b0ca3750891071b8fb42d1a547f74fe290dfba4a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7809/magpie-cli-darwin-amd64"
      sha256 "c575e141b64acb551af5a52632f883e9186f13adea997289ca659af645c82734"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7809/magpie-cli-linux-arm64"
      sha256 "98ca9096a879a4dbdf4a939538efcfb1bbcd0980345fe3d7d3caba278b620ff2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7809/magpie-cli-linux-amd64"
      sha256 "b4975cb0f92a25beeeee3e3d366cb238303464609fe574febb05284b94f938b8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
