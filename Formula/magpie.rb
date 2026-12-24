class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7515/magpie-cli-darwin-arm64"
      sha256 "70d96983d3ea6fed3f910a97f8fe481393da5a5f24ba64fa3715e49e6c341734"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7515/magpie-cli-darwin-amd64"
      sha256 "886f4c95596b03e7a1b59f8c85a597cc5469a408ed799cb810e692671dec7e52"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7515/magpie-cli-linux-arm64"
      sha256 "8f961dea6448b4a6d3e1428fbd51d350ea7a782fe4845a6aac985b9fd3a58a32"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7515/magpie-cli-linux-amd64"
      sha256 "6ddd4a24066900b0c043fe77b6637e38e4237651233bdeb545ee0050fa51a0d9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
