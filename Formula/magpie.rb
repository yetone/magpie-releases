class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6869/magpie-cli-darwin-arm64"
      sha256 "4b286809cd203d618737ad78c72db462e8d1fddb4ebcee8b2524af700dfcfcdf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6869/magpie-cli-darwin-amd64"
      sha256 "b47cd193786cb4529111d5a27a506f1c1013f0ca058e5df9b4081aa3b729d618"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6869/magpie-cli-linux-arm64"
      sha256 "c04e36b4919ccf91e6e53b8dc768ea2bf19960eea6c59b1e46f7fff5c809fcb7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6869/magpie-cli-linux-amd64"
      sha256 "569c698003025f020a4b508aae216f60ab21f39671377d139b9d131b3b65e7ad"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
