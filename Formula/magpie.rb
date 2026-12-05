class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5750/magpie-cli-darwin-arm64"
      sha256 "f24f58fb93843f4e7c68b644da037067e1c5063c403c722b415f07b7f4f9406d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5750/magpie-cli-darwin-amd64"
      sha256 "3542344ea5cac6a936487fb664dbcd15d2ab0eeb2f15f8198521babd6d44311a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5750/magpie-cli-linux-arm64"
      sha256 "14c1f9e4419e11236dd12596f35bdd36084d21e31d2f7b0b9cdd08deb9f74f1a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5750/magpie-cli-linux-amd64"
      sha256 "ec24bbf37902f7b160aa4356ba133d1aa579ca723b169f13632d8152b6fc1908"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
