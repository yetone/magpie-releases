class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5276/magpie-cli-darwin-arm64"
      sha256 "474236912d285750a5d45a6b076dcf7706e91eedf95a4889013e8fbb2eff4777"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5276/magpie-cli-darwin-amd64"
      sha256 "19311a7a6927856fa1af480ed875fee0c9e7367ae1c8fed2fc4e1eb28c689596"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5276/magpie-cli-linux-arm64"
      sha256 "b96d9593d40645e1243137455388f784cf676160a6a5624550f5a4843bc9e9bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5276/magpie-cli-linux-amd64"
      sha256 "b7f9bd5e62f179aa5267559a91657490c74940b29b63351a41a0fa3ef5282687"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
