class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7271/magpie-cli-darwin-arm64"
      sha256 "3906ef0c62395a1d1e09e4c6325b709f2fee72f1bdbf1eee5d642aa0d0b80ef3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7271/magpie-cli-darwin-amd64"
      sha256 "8563dc17f11fd677a4d97ef2524371500c6384f36173dd399a7be83943cb1b21"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7271/magpie-cli-linux-arm64"
      sha256 "d925dfcc0dfc3ce791cd3cbfb18b3bd5569df889658916104e73b394c72d7510"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7271/magpie-cli-linux-amd64"
      sha256 "830a29b19a7cfb2686e3ef1cbfd95875d78bb0184ae6bf4e6d3d199b4000db37"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
