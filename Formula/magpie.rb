class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6603/magpie-cli-darwin-arm64"
      sha256 "25a40273780d3f7f8b9f0e5655701cd1655775334c02ed70131784606fcff091"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6603/magpie-cli-darwin-amd64"
      sha256 "2e4afa84efc47ebd6c157a146932a715cf395c053d6b5499073b391cd48e22ab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6603/magpie-cli-linux-arm64"
      sha256 "5594a6d34a18919dbc2ea98db96d3b8012b9e57f20a5dae4d53f0ffe80571119"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6603/magpie-cli-linux-amd64"
      sha256 "5a4c95a89656a4da2a05b5d7c70b02d731104bc64a6060093e3d6754782f242b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
