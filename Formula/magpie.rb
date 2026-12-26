class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7786/magpie-cli-darwin-arm64"
      sha256 "85a47759062ee2565d9ffec7aa503deaec6208caaeca272ffcf4a7bed46b9d51"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7786/magpie-cli-darwin-amd64"
      sha256 "e74eec4b67ee772b773dd1bdf8fc39671032ca56d13877db3cd5461712e6a884"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7786/magpie-cli-linux-arm64"
      sha256 "d14cadfbc98fa6991b566f1157afe15dbcdec1784bdf6ba9613486cba883c5ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7786/magpie-cli-linux-amd64"
      sha256 "70fb0a8065da82f201ee60dcb2f74dc5dce7fe5bf7d37934ba3cd3d6ca3dcbf0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
