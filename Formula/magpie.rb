class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6095/magpie-cli-darwin-arm64"
      sha256 "497c84bff1740e57a0c43db8319bafb6c33d63edb71946d1fea6b721c4276b51"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6095/magpie-cli-darwin-amd64"
      sha256 "2842e5c3938c4472898466649eb389a0277b940fb4980444d5a2bf21628bd998"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6095/magpie-cli-linux-arm64"
      sha256 "c85cb9db8d6c6e657728628dee548733189882f172993304f404bbe3ba75d4b0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6095/magpie-cli-linux-amd64"
      sha256 "6582d656468e7b2aca9f35b2cc57eba9a83b9789172f9fe6599c279589647eda"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
