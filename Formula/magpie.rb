class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6171/magpie-cli-darwin-arm64"
      sha256 "126c8ff952d559c7c95b50fbebdc0a4b4b5847051e4fab794eb9cfc0d5147520"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6171/magpie-cli-darwin-amd64"
      sha256 "f2b24bee55c5daf92b1ca883733226eeef05f6383991af277857d7f58e5a2c01"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6171/magpie-cli-linux-arm64"
      sha256 "bc1d0a7cc569ce87bc91845d8a6bbc446ec58dce18b38df9497922f1760b0c5e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6171/magpie-cli-linux-amd64"
      sha256 "9b9e80e4207d7bb00d0073d0fd5127561c57c8ed3be4ad9310e8a9bc38542987"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
