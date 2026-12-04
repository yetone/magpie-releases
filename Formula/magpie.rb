class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5659/magpie-cli-darwin-arm64"
      sha256 "5a7b5d4a4c2c06d30c9adfa05618800868df75515ab624c090e033b60b9d4d33"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5659/magpie-cli-darwin-amd64"
      sha256 "02dfd1b6d5677f43ee3cf8a711366c24cfbf0fa8b30aade4ce1549d6c1889b1d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5659/magpie-cli-linux-arm64"
      sha256 "67ce5a304b3960aa000c6d0e436a61ba11e2f586c860b0d794ad0bf14aa5b849"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5659/magpie-cli-linux-amd64"
      sha256 "1dd79a501d0ee6a8de9a3fc4df8a9d7c11153ade9d9c178344eb7952cc2b54c5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
