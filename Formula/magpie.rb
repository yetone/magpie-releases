class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5428/magpie-cli-darwin-arm64"
      sha256 "f8505761f94894d220972c2d1feb4bb78621f0916021143307df721f62958361"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5428/magpie-cli-darwin-amd64"
      sha256 "30308c28ec9f18b748f5c4cbc8452bc61411715499ef6c972ba63a7e932e0ffb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5428/magpie-cli-linux-arm64"
      sha256 "8ef647ec658e73c04d4b143a54b861da56121e364092dff7b1ab3f75f1a563b8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5428/magpie-cli-linux-amd64"
      sha256 "5c4f0e1c66fa6b543b2934dacf58ced7b4f9122787e118df16ba87d3fbd7ed2d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
