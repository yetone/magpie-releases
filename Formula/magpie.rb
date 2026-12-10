class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6157/magpie-cli-darwin-arm64"
      sha256 "2d247e6224de0c420362f90df018ce210038f798d6cc2020a88617d83422eb47"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6157/magpie-cli-darwin-amd64"
      sha256 "b2b808c946e4246a77c341ade3db26351bfe27ea3a556d4cc3d46cfa8cb7673b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6157/magpie-cli-linux-arm64"
      sha256 "89e34622d9e3d78cad680cf4bd35da881621b9e2d3c12e72908a155d3e4e56c3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6157/magpie-cli-linux-amd64"
      sha256 "9beabe648de5d743bec4f95572afd15fcebd7c68e34e2c0d6cd69a860fa02e11"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
