class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6696/magpie-cli-darwin-arm64"
      sha256 "cee6559342a70d8671f85224801386b417fa19fd39da43e3e1e93b81efe8a955"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6696/magpie-cli-darwin-amd64"
      sha256 "708ae81d0daca5615c6ed6f1e49f8c5df42cd8d1e462d7ce91b54345846432e6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6696/magpie-cli-linux-arm64"
      sha256 "dc22dba5882041b4487a6930f8abc7bebfd5f670d9be1fa6e32060065df66e03"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6696/magpie-cli-linux-amd64"
      sha256 "17953122364bb9978fa1eb00853563a55f9ce042534c509ac852be43e1ea8ab8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
