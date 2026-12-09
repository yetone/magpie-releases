class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6044/magpie-cli-darwin-arm64"
      sha256 "c26ac1a56d0488915dd76d8743c0896c32130933963a8ac63c5b10a6bda7bc05"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6044/magpie-cli-darwin-amd64"
      sha256 "571209d457c96829525d89f4637f54a06f7426e790604b0ed8c65eea9d40995a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6044/magpie-cli-linux-arm64"
      sha256 "aae86668fcba1958eacb1f8557c2a89485761e763e507d37888e1226bc67f5f2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6044/magpie-cli-linux-amd64"
      sha256 "40b499f5a823921bb4ea3b6baeed1af61b3aadadb06c7468bd2742b45d5ed69e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
