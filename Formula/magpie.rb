class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7937/magpie-cli-darwin-arm64"
      sha256 "05d06c63847b6813f24903d4eb2d639a875691b99504f8dc042d4201813f15a8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7937/magpie-cli-darwin-amd64"
      sha256 "a30368563ccf0f990e88794b9056ffc791f727ac60e26c3616e8507948d2c6ee"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7937/magpie-cli-linux-arm64"
      sha256 "c23723dbf16cc74d4ce8235d281269b9b308cba55d496c790af87d70c1abff63"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7937/magpie-cli-linux-amd64"
      sha256 "c1dbd976fa57847ecbd49616ad147774d2eabaab27192a6015caa8295ceb5f8b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
