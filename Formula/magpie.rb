class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7892/magpie-cli-darwin-arm64"
      sha256 "1d92d1c52d6849f674de2266a7e02b6888a588a282559b7b7a74038ca5020008"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7892/magpie-cli-darwin-amd64"
      sha256 "1f939afaa0f5618e136fd07f1177fe4dd37c66992f6eda685c96f43e0c5bbe89"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7892/magpie-cli-linux-arm64"
      sha256 "62f3b9990f7ed632c9fe01954011e6d9a612ec6d9a3dc8db08c901727fa02bc0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7892/magpie-cli-linux-amd64"
      sha256 "dae4b3fbf8018ad9565578321cd947e8a838d55360f4cb4ed37b77cdab11d972"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
