class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6613/magpie-cli-darwin-arm64"
      sha256 "d9d7e8fe35ee69a78edd23c48427cca7c4b1b958225b60b517c1ac0aea56f93d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6613/magpie-cli-darwin-amd64"
      sha256 "068fd739fc13a5650c0f911fb94948ab466265c39fdbc43d108d1c9cbca5632f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6613/magpie-cli-linux-arm64"
      sha256 "d508d33f9eebbd83ead33b3a34f8ba6646446fdfc52959677770dca7bfbda0d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6613/magpie-cli-linux-amd64"
      sha256 "6aae20972e3cc067faa92004577e8f9765f8f6f0e869a04fe8c38b5e14bb2beb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
