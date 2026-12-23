class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7185/magpie-cli-darwin-arm64"
      sha256 "10156d778e193265b22a3219da69f59912f42bb34466221fe69c6c0504d1903f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7185/magpie-cli-darwin-amd64"
      sha256 "bc9b04cd6c475d7f4ca0c6a86d6855a8b20d9db85752a7bba2f1578887ce1c4f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7185/magpie-cli-linux-arm64"
      sha256 "1afd8d5a3a964d26446291a1291d51504df94102cd661854db041739a59916af"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7185/magpie-cli-linux-amd64"
      sha256 "b9d52aac78bf27032437ba1f431692a4c7c00ed29e8b5c6ffe49e4f4f7acd22f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
