class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5824/magpie-cli-darwin-arm64"
      sha256 "1d41edd2657cd9b78081709b40f8061ea088b8ef318dd7fb89769f257df602a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5824/magpie-cli-darwin-amd64"
      sha256 "4d9d451a7495e5fe92f1aefe6f9833498170c6a828a3df50d238204fe4157427"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5824/magpie-cli-linux-arm64"
      sha256 "d24b655fef7bccb8eea12d323a91d3892f574d0f5dd859ebc0125e33b87e49c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5824/magpie-cli-linux-amd64"
      sha256 "ace02176a457611c7cdb86640ea3b15473a6625ab466f8f8e92d8cfdcfce6051"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
