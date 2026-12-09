class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6002/magpie-cli-darwin-arm64"
      sha256 "d28901f4bbc7ea8a30a2c1e1be0e190c64287943f0ae240abe909e8875b3f71c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6002/magpie-cli-darwin-amd64"
      sha256 "26e0b1461784b051efdb628df084aa4ea5dcd47d53ca3cd9f1012d732ebdeaaa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6002/magpie-cli-linux-arm64"
      sha256 "1ac18a923fe00f32aeed129dd662657daeb47c707aaacd1905e9aaf9b4ea1565"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6002/magpie-cli-linux-amd64"
      sha256 "ebd151a02f483d3320820251ce2a32ff5a76a4b22b91eb1af2d2861383bae37d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
