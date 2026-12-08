class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5945/magpie-cli-darwin-arm64"
      sha256 "286aa75021b2d9efe126f791abd09f50a8e5cc65463fd3606f4f7fe1f450566c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5945/magpie-cli-darwin-amd64"
      sha256 "0147e042becdc0f49787c1501d13b1387afd76b690ed150c983a5f1f46164a05"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5945/magpie-cli-linux-arm64"
      sha256 "4c596660c789601ca3229aa2780573a927cbeb5d59bac5a2840653af4966f676"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5945/magpie-cli-linux-amd64"
      sha256 "0d3fabec3f10b2840e813e6564b9b9e7e0407f90ebffcf2d1b61c77d01c450bb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
