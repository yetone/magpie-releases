class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6766/magpie-cli-darwin-arm64"
      sha256 "bc936efda9dd6e3cca5fd7b3c5d8387191c7f61bfcd8c7da257e2e153625bf6d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6766/magpie-cli-darwin-amd64"
      sha256 "a0996fe55b619d15d00152018310d87c690de0a1e50b02cc6e45931517ebd488"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6766/magpie-cli-linux-arm64"
      sha256 "be427bb2e1f3c665aeaf2a8af441a5a42d984c1afc314eab9a5da1971c5db21a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6766/magpie-cli-linux-amd64"
      sha256 "ded84584847ec8e22be9bc10154cb8385a4cd1cd965a2e2b7bf527e8afbd9b97"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
