class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5364/magpie-cli-darwin-arm64"
      sha256 "6b128c5d20ec7d1e41467cafe4c964d6f7e2c43ffab7984722233778551ca784"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5364/magpie-cli-darwin-amd64"
      sha256 "bb704c02400854fd3f5933caece66fb7aaaea6c7acb410e360e9aaaf67119218"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5364/magpie-cli-linux-arm64"
      sha256 "9ab2d2a623daa0d51117fce4a77a73b4e3b39c52bbabfdfe443bc06bc4ad726e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5364/magpie-cli-linux-amd64"
      sha256 "073775d7a7af70fbae71fc20b71951895ebc71c0064c3f0819fb403c5d41b7bd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
