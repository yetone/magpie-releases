class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6937/magpie-cli-darwin-arm64"
      sha256 "2cdae3b16cc7c8f79f6f1cbe3f0064251d50c18a2d457f8f9ba3343b51b5e311"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6937/magpie-cli-darwin-amd64"
      sha256 "f7d8438ad6dc6c57fb0cde6a688797c6140fd47282fd336d9ef470e859b0df29"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6937/magpie-cli-linux-arm64"
      sha256 "c8059ff29b88c743de2da3072cb1f2faf8b7d5fdf2e0faf6d751d9d222137a82"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6937/magpie-cli-linux-amd64"
      sha256 "88787c74cb3d644aa7c2e83c94f3bfba3b44abe74994db489002ad1d7fbb0e80"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
