class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6470/magpie-cli-darwin-arm64"
      sha256 "9da6c3e3850f03b728876b54b532cae1409622298c68e5c9e8ed8e051b08203f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6470/magpie-cli-darwin-amd64"
      sha256 "f36aee64e9f13083b5858cce9348a6cda099ef5c4d12ecd99a1832352dd5f154"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6470/magpie-cli-linux-arm64"
      sha256 "4090b9e3dc0b4c04eaf0c356b5b339f116f0d6cd978c15f04db2f4e0295059fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6470/magpie-cli-linux-amd64"
      sha256 "f372654ba1da2104a2fdd296ee4425f48b717efbecd0c280b6ba5fe0ac56498a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
