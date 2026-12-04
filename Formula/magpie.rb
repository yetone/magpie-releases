class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5598/magpie-cli-darwin-arm64"
      sha256 "26f021dbebcdf0f5357dedc92bcfef9df29317ab97686c0c9da9574eb5958c7d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5598/magpie-cli-darwin-amd64"
      sha256 "f8a3649400c0d5bd4e8e0aca153f2959dede17e877d3869ef4065c1d9d38e753"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5598/magpie-cli-linux-arm64"
      sha256 "9bf30f93793fc7d6c52fda51850c37808ea7c6fa0c581256ee96029fb7978608"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5598/magpie-cli-linux-amd64"
      sha256 "2686e48815e2a45279e147fdc271cbc910dfd4d6ee901e7a5d7a252f0c0a8f01"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
