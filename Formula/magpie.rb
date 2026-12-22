class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7114/magpie-cli-darwin-arm64"
      sha256 "9ed2f8e7cc5574a9e5c37e3c6e2bfba23c1b74f9c7c3c992660bef311223a424"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7114/magpie-cli-darwin-amd64"
      sha256 "6dc955b15ac0d5b33672e862ea143b4db1b350e2e7572f5ccce66a7253f65e84"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7114/magpie-cli-linux-arm64"
      sha256 "1290696cc85731ec492206a16679608efc460d12eb0acb056977c82a578e3a21"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7114/magpie-cli-linux-amd64"
      sha256 "fc90df47cc8da3378c8f2e33528cac44d7a8b99bd5acb733595b5a3d1388138b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
