class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7232/magpie-cli-darwin-arm64"
      sha256 "49ef333fbb7cc43cca99059e77136911e12f133d4a8542665d58d5dd7efbc41d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7232/magpie-cli-darwin-amd64"
      sha256 "d0241a5d1dfcd8faefbe00f5a3488feac64c71d21523802debfb63fc04ff34c7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7232/magpie-cli-linux-arm64"
      sha256 "6bbeecd45a6e7fe1aa5db4305d7db42237d5df5dd5ff8bccf13153df0cd765fb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7232/magpie-cli-linux-amd64"
      sha256 "f76df4ac7ebbc963977bc1b5518852f1c157b88bbed28bfff34ef1244e1d8395"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
