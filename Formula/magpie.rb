class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7510/magpie-cli-darwin-arm64"
      sha256 "060741312b3c248ba3d72ac52a2d0bc1767693f6a0990ed3ccc0cafc140a7bf3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7510/magpie-cli-darwin-amd64"
      sha256 "a1b381763dce538239acfda842d8b41386e78a37896edb3e91cf269f42423c3f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7510/magpie-cli-linux-arm64"
      sha256 "288d37882d91b7f647da28986e5c578e3453b6e60c3ca8f40aebd4fd80dc82a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7510/magpie-cli-linux-amd64"
      sha256 "fac690b7992c3dfd1343029ebce7260d8931347ce4227359f49c1373abefb373"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
