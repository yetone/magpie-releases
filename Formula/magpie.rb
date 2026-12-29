class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7988/magpie-cli-darwin-arm64"
      sha256 "c516c9ea0236c4cd8dd1e9b3958366cb42236293dd40109e43922c26888dd7e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7988/magpie-cli-darwin-amd64"
      sha256 "7aea538d699e44be3010985ea206e4d16f296e66eb05cc8c6c4760d07b85b0e1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7988/magpie-cli-linux-arm64"
      sha256 "ca8af03d142f739d213198575837860237af836d042774d660258e7e3cbc0eb4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7988/magpie-cli-linux-amd64"
      sha256 "3b03042b40fec52466326ce25a36a4bdc54c69bafc43a663a85b7e29a39e32f9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
