class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6331/magpie-cli-darwin-arm64"
      sha256 "c2ba84a071dbd72668de6201138dc7cbe919878aa1e1d613f61dc6e83c511d04"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6331/magpie-cli-darwin-amd64"
      sha256 "811cd95144f367c69530bd96ee403a9285dee32425fc8320eb6de0472a172ea5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6331/magpie-cli-linux-arm64"
      sha256 "b0fa1e8f2478d2bb1057cebcdfb4b3b7d5d25572092e61ff44e4b4c8e1cfcadb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6331/magpie-cli-linux-amd64"
      sha256 "dce16ec062acb25e68112c4ad5aedca3b9b3b2964eb40a79078c288184a04c93"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
