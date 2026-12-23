class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7278/magpie-cli-darwin-arm64"
      sha256 "614edd3eda75b2ffd3b46b94249cecf14f1a40682fce74fe65a299873180d031"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7278/magpie-cli-darwin-amd64"
      sha256 "9209bf85460d39c5723cd4742ff1db2ab203f90a9016d05e0179120ef28ed0fe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7278/magpie-cli-linux-arm64"
      sha256 "82326cc4e56f525110b85ff8789a73f76fa288ad2a3c5f1e4ce159e989bfec6e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7278/magpie-cli-linux-amd64"
      sha256 "806f17b34434dcf2f05bd7c687682bf0ba03ca1ccdb84b193955847e72dc653f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
