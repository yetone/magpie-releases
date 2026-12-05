class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5767/magpie-cli-darwin-arm64"
      sha256 "9fae01646d61d67bdd6716fe28a7242d916eb2e86b333380198a0a7a5f5aadaa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5767/magpie-cli-darwin-amd64"
      sha256 "88d71dbb4a5783d731d4408664504f97f9c6f826e6059148a2f7389cc5963d03"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5767/magpie-cli-linux-arm64"
      sha256 "9f869f8c9dbb53a4b4bfb09a889da0dbc55653927bba85058c7b899592fa692d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5767/magpie-cli-linux-amd64"
      sha256 "9d13ccf6414f4b02343535f4f9b501289edc095d7c38cf2fd8ec7575f80e3581"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
