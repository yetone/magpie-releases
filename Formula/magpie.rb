class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7523/magpie-cli-darwin-arm64"
      sha256 "97fdf9fc51283fda6c2db765eb24597bad3f3813f90fca2718c44de236c9ff54"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7523/magpie-cli-darwin-amd64"
      sha256 "a8e81c7e2e85231e22c10e1540705655108de82ab49705e1e5a43bd5c86ce5aa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7523/magpie-cli-linux-arm64"
      sha256 "bd3ab8ad4a79d64fa62d57417380cb8f0085209399d3af484ab0ea848adbee81"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7523/magpie-cli-linux-amd64"
      sha256 "bdc4b86cb7c40eff21f821d9d3fc0bbe8a9effa63820eb48fe60c971ac295eaf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
