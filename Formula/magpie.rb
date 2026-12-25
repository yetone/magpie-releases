class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7694/magpie-cli-darwin-arm64"
      sha256 "bbfafd40d38bc856ec57c6b7da0d2f9741ebe45bab394bd261fbfa58d163ae7b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7694/magpie-cli-darwin-amd64"
      sha256 "36d6266054dea695d53a741c12247246798d511467f97f0d4b84dccf5cba98d1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7694/magpie-cli-linux-arm64"
      sha256 "fad8fca05ab7cd776d9b2fc5c3dcbf521145aa2300cc1e4b3667fb0ab7ee7385"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7694/magpie-cli-linux-amd64"
      sha256 "1237e90520bf9bc44ed7f587b2b11f9b6ae3ef707165efcdb5779e84a1012908"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
