class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7890/magpie-cli-darwin-arm64"
      sha256 "e01df7ef5b7b851d42fa18333350e8b925681121d62b58fda93b55f2475c68e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7890/magpie-cli-darwin-amd64"
      sha256 "a9c95331aafa4ff1b02a44de0637e95dbca0091f77043bd652d367f392d42416"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7890/magpie-cli-linux-arm64"
      sha256 "86f676cd7a62d315da3e9deadc0caca9ca8fccc66158356f9d468e8d41b6a32f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7890/magpie-cli-linux-amd64"
      sha256 "597c55beb3afffddef32f6687b9eae27d7cc670ef83bc7aef5a55ff265281610"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
