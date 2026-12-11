class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6217/magpie-cli-darwin-arm64"
      sha256 "6508fa03c083f6498e45db69da0d42d575a280fae802a2cb6d6df8497a9e73bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6217/magpie-cli-darwin-amd64"
      sha256 "88bf972f414fd0f895d12437121e19df3b14612c1de025e5423612ae09841f32"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6217/magpie-cli-linux-arm64"
      sha256 "99d94703df0a9e7ee49941110f0e4a4027f052da1b1e573a8f506f6090ff1355"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6217/magpie-cli-linux-amd64"
      sha256 "3d372598ce9246e2e1f3de0d54525120bb030eac6899192458d6ac3f6535c32a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
