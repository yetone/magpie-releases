class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7187/magpie-cli-darwin-arm64"
      sha256 "b4e13c0ad36ed9c123fd306c27c56b61198b07353fdeaac686a441bcbc690ecc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7187/magpie-cli-darwin-amd64"
      sha256 "3a3524a8fdc5ecf666d2af33c770b0e2cf70e6a378bd711a7b5e780e1ea49e24"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7187/magpie-cli-linux-arm64"
      sha256 "11ac363ba2fc679f7f7efa36da485d9d4e5ca9377ba3c63c33d7f48a97d2bf47"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7187/magpie-cli-linux-amd64"
      sha256 "9915eea53b9e8ce25d414f1e9bc17c2c9e1333452b1dcffb67374e771b868c1e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
