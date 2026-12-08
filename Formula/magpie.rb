class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5939/magpie-cli-darwin-arm64"
      sha256 "69ef9f23a9dee5ce659921f1fc947aa7833a77690389f0ceadbc300520a6001f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5939/magpie-cli-darwin-amd64"
      sha256 "91f70bd5204362acc492e7e7b3a1cf7fe929aa4afbd9942313196c7f2e8373bf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5939/magpie-cli-linux-arm64"
      sha256 "a108cc70fea83dee158b62b96b66b52e3c2b192efc0e6ddc85ab90a123ba63d1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5939/magpie-cli-linux-amd64"
      sha256 "a9132dad8aab499020dcae84414d21f7e7aaa0d54bd3f9f8aa9c901900dbcebc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
