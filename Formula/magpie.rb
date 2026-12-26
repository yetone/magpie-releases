class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7795/magpie-cli-darwin-arm64"
      sha256 "812093b53068b7f9e5ec2e83d0495722fd045f8034b1015feb3a8c3b46accf7e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7795/magpie-cli-darwin-amd64"
      sha256 "4c821567a31028926dc3eb0fc3cfe922045463574529fcc21832e7ed80dce9a8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7795/magpie-cli-linux-arm64"
      sha256 "d44699ed4488a5a6b1eb8b4bd75b3c0fbf53c9a644c3feae18d709644be5c88d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7795/magpie-cli-linux-amd64"
      sha256 "807385a834b814401aedd368ee0c03c1a7bc58ac2d586c451886477bf98ced49"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
