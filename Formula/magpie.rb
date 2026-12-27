class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7885/magpie-cli-darwin-arm64"
      sha256 "cfe9d60fe04e9a6d0eabcd10657f9b6c6f6a4b2857d6609e03e54dc02ebaa890"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7885/magpie-cli-darwin-amd64"
      sha256 "131d357e75bf9b360cb2ab93c892a03e10a3b6a3642eecb58df3834e92e085b3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7885/magpie-cli-linux-arm64"
      sha256 "bfdd4fdb537fd094aeeec14dafbffb2d7c08291c16200945b7b90bb196700906"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7885/magpie-cli-linux-amd64"
      sha256 "d7831204bc3bd5e22a7ddd50f6e2c0d5a44e687af64c4ed17d11cbebd1f90a7d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
