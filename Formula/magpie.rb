class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6013/magpie-cli-darwin-arm64"
      sha256 "daa28abbfd94720b6eb3bcbc664dda240a27aadb8f92507ce1fe5660bff08a3a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6013/magpie-cli-darwin-amd64"
      sha256 "0e80424a9a63e4ef333bf4965501f2f094e60449c1ffe11802d773d9cddd0325"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6013/magpie-cli-linux-arm64"
      sha256 "e32fbf80c0ae3b67c408c2fe07449321f2fd85eaaa2813b3f7a8c7a5d32a7d0c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6013/magpie-cli-linux-amd64"
      sha256 "13aa1dcc0df7a998d96ccb880c884c2fc2fae4da23a5fb389df0a8e5cc4370e2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
