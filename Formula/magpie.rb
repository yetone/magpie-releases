class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5059/magpie-cli-darwin-arm64"
      sha256 "8591b90b1a2954eaa23f260d3a65b1886b073b6bba2fb72f054f9a5df78336d1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5059/magpie-cli-darwin-amd64"
      sha256 "d541ec49201f1e78d1fda9edbe57ccdc3c871f05744aa883db2920ae1dbe139c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5059/magpie-cli-linux-arm64"
      sha256 "340a3ae9abdf8c15804aeca4386a0de7bce3858c85f7815b203bf6ff25a1f408"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5059/magpie-cli-linux-amd64"
      sha256 "096b5bfecba9e05c904f796b85d6fbceee99dbc4610073245c3688a043f08c9c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
