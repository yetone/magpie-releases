class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6678/magpie-cli-darwin-arm64"
      sha256 "9af9cc5e633b7a486a07b7b4564b7d6c499c304af34174ffa3cec2c1ec63d8d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6678/magpie-cli-darwin-amd64"
      sha256 "3e15934406e752c889f08711051176ea57681b87c412cd97de5a2e8abaf2697f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6678/magpie-cli-linux-arm64"
      sha256 "e4c8f7044e6d4d228c58cfa9c98706de6b5a158dc74b2afa4cd26487a2eb690b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6678/magpie-cli-linux-amd64"
      sha256 "3a711e25ec8bcc7b3dbb1a09b7bdd0eb111aa0feb9228cd6e52e42a51ea958e9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
