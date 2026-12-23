class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7302/magpie-cli-darwin-arm64"
      sha256 "a5d3c9db6a6b9901dc09da8d0183fcd2eae465bebc35155680c0a244c51003c0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7302/magpie-cli-darwin-amd64"
      sha256 "931edb076af2029a6317db950fd4558a9a933af14f7e28a262bc480f669ecf66"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7302/magpie-cli-linux-arm64"
      sha256 "d23d38fb2c86aa4076806e7b4a9812e07db570b066b3e3ad79d08c260df1008d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7302/magpie-cli-linux-amd64"
      sha256 "ef1db5d63c4946f4da42920d5b28351a2e7519a97db736b4af96d74e31872740"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
