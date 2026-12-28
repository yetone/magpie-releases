class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7893/magpie-cli-darwin-arm64"
      sha256 "8e452b120d8aecc9150b179b2950c0bb488aecc6c9b4f5d99c52e44728296084"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7893/magpie-cli-darwin-amd64"
      sha256 "1c08453c48e4053e6f9c83d7177e64261458757262fbd3bfea51191a3818c9f8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7893/magpie-cli-linux-arm64"
      sha256 "71111e53b3e224e9e59b1698a812fe9fd7122c8049011cf90583a0c0ad6ea4b0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7893/magpie-cli-linux-amd64"
      sha256 "62d777018c204b35b8b626195a9211a8f34defa635952ef26a60410b29faf322"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
