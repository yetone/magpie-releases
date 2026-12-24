class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7413/magpie-cli-darwin-arm64"
      sha256 "d57e17494c78a88cedb15b28f9e7db820611d2625f466744ef9fc338adabe8af"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7413/magpie-cli-darwin-amd64"
      sha256 "62c5a15c0739369251486d0378aa07bb76e2decc66d84f14efbe0fe8528c5e04"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7413/magpie-cli-linux-arm64"
      sha256 "f530b778b59250eaaf0c324c07d010a6e4845c330118cac949aa93ce66f474a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7413/magpie-cli-linux-amd64"
      sha256 "94894615ace20a43ea206fb37e20b7c24d2281ac3b557cf38c28dc79793885ce"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
