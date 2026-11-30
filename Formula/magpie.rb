class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5216/magpie-cli-darwin-arm64"
      sha256 "35580a9c6d653b03f11cf09b880fe9e4c29a35a665691d743c87349ab03e35a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5216/magpie-cli-darwin-amd64"
      sha256 "a2912710826d5273b1cb205f39fe90829e1045e8b5ac88568b14c636d19e5c3c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5216/magpie-cli-linux-arm64"
      sha256 "fe3e09b9dd4306072eac55ed6cfbfffa1f9e2961fcbd15baff425c66daf17605"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5216/magpie-cli-linux-amd64"
      sha256 "cf13f66e71bc4d8f886d0c97277e3016701fff13684dae10a417a8daf986b684"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
