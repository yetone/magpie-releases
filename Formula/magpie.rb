class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8060/magpie-cli-darwin-arm64"
      sha256 "aa5baba7607a1a95b69d1c5c8982e955f618b5bf1b1c749896e17e887498eee3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8060/magpie-cli-darwin-amd64"
      sha256 "fe9289662e9ba75130339b945431f23995355b24397b84a3e0a2325ab924fd81"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8060/magpie-cli-linux-arm64"
      sha256 "05bbd39806b2cd4cf36444f58bc9464dfba5ad8ddcb027b9b6e154734f269d3e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8060/magpie-cli-linux-amd64"
      sha256 "121764c62ff3d6f7f160fe749d0febdbcff5c4fdc6c2182745ec353dcae6f4d8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
