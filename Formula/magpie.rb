class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6595/magpie-cli-darwin-arm64"
      sha256 "51c8b419803ebd03d516958de8a0fbc37ea796a857c2c4990673844e009b074a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6595/magpie-cli-darwin-amd64"
      sha256 "5adbe871df5ab9db2e16cd30a536a4ae7cf33ed12c6729e2fbea2bad38b7cd71"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6595/magpie-cli-linux-arm64"
      sha256 "e176710d09e63137636a3db1b1bdb05aedf745209cb3889377232228f628e4a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6595/magpie-cli-linux-amd64"
      sha256 "0bb66c282c679c5000edf5166d690f80d6a4457a66b97bcebd7e8e9a3b5e4c36"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
