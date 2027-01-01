class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8178/magpie-cli-darwin-arm64"
      sha256 "14a9ba8fd7ae4e81f584dd7700bb6f85bdd7b223dca2f428846f6947440484f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8178/magpie-cli-darwin-amd64"
      sha256 "1413887986d24c6bf986607d42c74d14207849703826b84faa6bea87d8ef3204"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8178/magpie-cli-linux-arm64"
      sha256 "fb9a80bc5d8073452f61fb537a1f8fa8cbbd0cdd22966db9add06a673e958527"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8178/magpie-cli-linux-amd64"
      sha256 "b7e4e4bd66225e246d530d55a525ccc2b8e828491707acc36b57349ce0d90f40"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
