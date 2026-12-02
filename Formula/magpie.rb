class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5399/magpie-cli-darwin-arm64"
      sha256 "6d8fffecf6ecff36b4ae67a50949405d5f55aca2c54e99121e1a4e3bb11a4109"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5399/magpie-cli-darwin-amd64"
      sha256 "0f1cfd7f45fa6c8a4c79b46ec10cf2772f8e66ada4e63bb08e8c4b99cea8cc6f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5399/magpie-cli-linux-arm64"
      sha256 "b5002e7d2c48848a1e78dd4a804778d8e8f2ee6a898a888c0de484d9b833d86c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5399/magpie-cli-linux-amd64"
      sha256 "6e619da3c2da09bb2b0b4c10645afe86934dadbeda7c8608caf83e1c6d7b90ae"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
