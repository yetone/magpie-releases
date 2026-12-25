class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7699/magpie-cli-darwin-arm64"
      sha256 "b2be0472681b78e7a89bd6fd095038340b87ee0e54c3ba3cc1e3c8b511c39cf1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7699/magpie-cli-darwin-amd64"
      sha256 "d296a084a36754e21c2db381a148aa68e99984534af4706c8f7463e64a1ef767"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7699/magpie-cli-linux-arm64"
      sha256 "ba88653b2180794cffdc9e42d395d89ac7fc793b7a64a536a264cf88dccbe97c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7699/magpie-cli-linux-amd64"
      sha256 "9cd10eab871c69e1aed7f514640929fc389956b69ec94bdb49f60ffc6eaa5e78"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
