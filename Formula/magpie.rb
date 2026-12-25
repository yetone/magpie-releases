class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7638/magpie-cli-darwin-arm64"
      sha256 "0d9718cb87a459207fbad5a34627b405c3d074b033248ced31f8bf3e74a75b5c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7638/magpie-cli-darwin-amd64"
      sha256 "53444f21f6d3128269f1d3e97b43af49ca6538c5e2b9a95de8698db2f49200c0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7638/magpie-cli-linux-arm64"
      sha256 "bd2ffa5e10e682b9e607cf74758420b9736e7406ca69cbcd5169864f58b9df8a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7638/magpie-cli-linux-amd64"
      sha256 "cd83396f8d4e78bf599f0986b5aa3798c4be46df128bdf7152246a9008419bf7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
