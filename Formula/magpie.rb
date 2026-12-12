class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6338/magpie-cli-darwin-arm64"
      sha256 "853845b6f00daaf555115380efc5a78700a07960c29ba88c2906b1ad72193548"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6338/magpie-cli-darwin-amd64"
      sha256 "51c36b13f36c235256ed3dd5a9036e6f13a22c89f2be7c5d3eb7f990cf80a624"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6338/magpie-cli-linux-arm64"
      sha256 "991127f1f92b1be17a9904a76cbc1bdfe7e6ec028006f53a1e6ecb48b4db8da1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6338/magpie-cli-linux-amd64"
      sha256 "22004879f5679448ebd7634369f6e2e831e7188134241dc08a26457a13dba88c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
