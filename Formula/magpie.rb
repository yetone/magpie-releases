class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6354/magpie-cli-darwin-arm64"
      sha256 "30e053723deb9d57ba33f455cd1c97806b6ab296a5c6ed4f6f21261e8c32ea6d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6354/magpie-cli-darwin-amd64"
      sha256 "cd6166d6703cea1351218b18ddc564fcc7df0556c4e22b6b350bfceda0f57c31"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6354/magpie-cli-linux-arm64"
      sha256 "69ce966b624e951e8e9c22a5b6159bba3d76d99c28323ffc3598227f37d30ef3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6354/magpie-cli-linux-amd64"
      sha256 "5a5d841ad8ccc1611e33216281773bec6b52fff649b168e4cc866907a0871d41"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
