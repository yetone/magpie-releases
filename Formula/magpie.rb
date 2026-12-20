class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6874/magpie-cli-darwin-arm64"
      sha256 "b9092e86283f9e43924c43358d3148337e80f4dc20580095d8f82b0399a016b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6874/magpie-cli-darwin-amd64"
      sha256 "02bc7f74a35265defaf81e4c1c8eaf99cd21eab465e2e9503677aa8ef92ca1da"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6874/magpie-cli-linux-arm64"
      sha256 "7788cd89b9e15090cad977626b0c114095abd68c4ab94e44d994d7ab364872c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6874/magpie-cli-linux-amd64"
      sha256 "14a797e3c94c079f11ccc2a29505b0548e3957d8beeb6cf2421321dda4a46d26"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
