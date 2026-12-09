class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6037/magpie-cli-darwin-arm64"
      sha256 "31ae13a76a063972f669c387e4c696b65a3c542c5c213ffc6221f654314c539b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6037/magpie-cli-darwin-amd64"
      sha256 "b7ad0ef88ff00da8083060303b8129a62415b25f472f49c6116588ba8e63d414"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6037/magpie-cli-linux-arm64"
      sha256 "5803db8820504cba60f3d5cad840499f328af8c0a7daca2bb63b09fe5312ce83"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6037/magpie-cli-linux-amd64"
      sha256 "f771bc8ac2535c61b3483391a8a08dde441243ea787c08ad09e9c43416a74062"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
