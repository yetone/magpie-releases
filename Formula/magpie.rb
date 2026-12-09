class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6009/magpie-cli-darwin-arm64"
      sha256 "c974a9e96ab78709f1e8813338966354a8965a025168b942cbfd1dd1625650f5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6009/magpie-cli-darwin-amd64"
      sha256 "2da4950c47aeb6e1d9cab3c0bded71cbd7c7e4e36750c4ef574f95ba7e422a58"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6009/magpie-cli-linux-arm64"
      sha256 "f458e551b4b6dbc78059f28e6709b5ccd2c7c3400005908b36dd5dea75a7992c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6009/magpie-cli-linux-amd64"
      sha256 "5b13a520cc0d350dcc330a137a33d8a493c1109947a05c8ceba1e89933fd665d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
