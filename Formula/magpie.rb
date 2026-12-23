class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7126/magpie-cli-darwin-arm64"
      sha256 "627cd11a3056a4289a877fd5700318e674fc1ddb8d35202d99025edca5b9f791"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7126/magpie-cli-darwin-amd64"
      sha256 "1f525731b3018db95c0bb9a8122671567e1bfb3388ab62cd7c201dc0caa94701"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7126/magpie-cli-linux-arm64"
      sha256 "a79cf7fc054b2bfd305e6c8ade3766e15214362faa8e23e2672fe334767ed8da"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7126/magpie-cli-linux-amd64"
      sha256 "b1f2ba3b434c03f2439bdd4f570c1ac6c5d13b0aeed2ac15edc1171cb9a4f392"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
