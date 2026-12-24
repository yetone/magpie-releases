class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7507/magpie-cli-darwin-arm64"
      sha256 "2413980ce7c521cc5bbc3323acbb89cf61f2fef42390966aa05de559455a7ce5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7507/magpie-cli-darwin-amd64"
      sha256 "ec219e0a14c790758c7a850e63e046677c43a36b355d6e9a0e968d57efb6d6bd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7507/magpie-cli-linux-arm64"
      sha256 "5d27f913bb7fa664ca607d2443df53489a49a9e10f96c116bb054a227c639e85"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7507/magpie-cli-linux-amd64"
      sha256 "7abd1ef13c3d5f6757590ebf10c0bf4d6c3a88ebaf9ba860551d1b10feaa5537"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
