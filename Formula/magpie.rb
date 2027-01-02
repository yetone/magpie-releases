class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8285/magpie-cli-darwin-arm64"
      sha256 "38750a2bd8a33f98aecee4f964e0e510f7a553d98eb7191c3c85adf3c355de2d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8285/magpie-cli-darwin-amd64"
      sha256 "b2dbdc0c1d291c671e43a5b47e31dc8bf9cb52ab96fd5b0deb1dea60747dd82e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8285/magpie-cli-linux-arm64"
      sha256 "f5ff6c6991fe3015eb50b687838c18f1e42c3a33a25dd271f1f2d8d7267ff856"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8285/magpie-cli-linux-amd64"
      sha256 "ed1555f5eaaff5d6ffe6b7e1f7fb1fd3bb38673b9143d724cf74e1ede6667c34"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
