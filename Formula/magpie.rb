class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8119/magpie-cli-darwin-arm64"
      sha256 "f32486387e02cb6caf992c77c246b89fa53c023f59ae1f8935249a9820386bd2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8119/magpie-cli-darwin-amd64"
      sha256 "c437da31c32ae13bd96317b483da714047fdb2f7fbc88d567000000e251e37b4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8119/magpie-cli-linux-arm64"
      sha256 "a71624965f428a87ddf66f01f75cd4e97033424fca52921937c744ec496fd6d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8119/magpie-cli-linux-amd64"
      sha256 "d3bd573d28eae68e709a5df3f63dc7113012ea40182630606fbdcefaad1098ba"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
