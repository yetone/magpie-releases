class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7140/magpie-cli-darwin-arm64"
      sha256 "cd551b63419b0bdeaeae89aba7343c0467ea0c3f9fd5f3b489a8ae48e7f9a503"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7140/magpie-cli-darwin-amd64"
      sha256 "e201b3f747a86b01fc224c1d6eaac4a445f0ab6b48dda71b681739277a48a1ac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7140/magpie-cli-linux-arm64"
      sha256 "0cbe2732aa9aee3a670854f306079c0af217e8f52d57e3c3501a1a6917620d45"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7140/magpie-cli-linux-amd64"
      sha256 "9e08f1cc575ba79dbbd034e347730208d8ff2225d46cf351ac6fa07c353a1b5b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
