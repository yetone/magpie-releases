class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7013/magpie-cli-darwin-arm64"
      sha256 "1dd10e1f476f68633b073e47a4bc3ff0de92db734aba4b92b709402e12b91d28"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7013/magpie-cli-darwin-amd64"
      sha256 "f57016b0f21c84a4449a33c88f65120f6c2f4a801cf62000bb7672abcdc5e027"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7013/magpie-cli-linux-arm64"
      sha256 "8eea4e8fea0db002b62531cf9c6ce12686b80f44e1caa9430cfa3df72e80fd75"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7013/magpie-cli-linux-amd64"
      sha256 "90c2eeaa30cae3863a4167fca9d17ce932afe5098d752933c91941ead477c8c1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
