class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6835/magpie-cli-darwin-arm64"
      sha256 "2a426a1276c27d7952fa72ece32c07ebc8cc337a332c47bc65c2a11fbdf0d290"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6835/magpie-cli-darwin-amd64"
      sha256 "214bc982f20027be67b786bdf066c0439ef27f85411257334adcdf498955e5c9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6835/magpie-cli-linux-arm64"
      sha256 "287847830100a1bb1323ffb3e060ef771b3e9583041384e76c0462206d8cbaee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6835/magpie-cli-linux-amd64"
      sha256 "82951a78a7454286bd71aec44419bf4b5ec6051dd05dad4e3048e9c1de65999c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
