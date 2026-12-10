class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6130/magpie-cli-darwin-arm64"
      sha256 "168cec9e367b820f0acc705f75619ada4db98f21b870e72d3fb4592e7e83d0b3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6130/magpie-cli-darwin-amd64"
      sha256 "4f47591e23b9e5cbf53b472c4c62f8588f27259b5956e9b0d02f56e3c20b3c09"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6130/magpie-cli-linux-arm64"
      sha256 "871eaf4cc6307a833cb2fda5cbad79105ae5984f0550dc922243d3359c552103"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6130/magpie-cli-linux-amd64"
      sha256 "7580b32517121185d225c5a3b89d247a1b4a8509930043f2a6e9b3f36be3c2b6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
