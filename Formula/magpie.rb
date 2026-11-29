class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5114/magpie-cli-darwin-arm64"
      sha256 "3b1a257246be7f8789987a331f90f6e421f4dc8dc9785e7fab483ab07db9bf0a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5114/magpie-cli-darwin-amd64"
      sha256 "1e80264a4ef531019d66f92abebbd12c772c4b452a96c776676d87b4c2294812"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5114/magpie-cli-linux-arm64"
      sha256 "03793e6b809c1d7d7bb2a189383d1042843a72038ed335e2653466cd9232cf5c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5114/magpie-cli-linux-amd64"
      sha256 "810bd2fef6207c3e96d9bdf3c90083f10a33513d1ec238e75d01bcefa077bced"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
