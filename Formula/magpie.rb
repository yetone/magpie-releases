class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8235/magpie-cli-darwin-arm64"
      sha256 "88a6ea423c88d551fac1e00a61983110b493a0683bea6e1ef215887ada7f8371"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8235/magpie-cli-darwin-amd64"
      sha256 "fe2a4fd2923c170a26b8f3762f8f3c57a01dd47ec648273d6aae9e8aec5abf6a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8235/magpie-cli-linux-arm64"
      sha256 "8d146168ea72c6bf9f328fbd7773fc79ad8d0fa254ee150d469af605ed42bbee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8235/magpie-cli-linux-amd64"
      sha256 "baa820d3827f34671b77f6842538d68a98bb8a1e495a1f7702258d07ee7f9370"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
