class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7925/magpie-cli-darwin-arm64"
      sha256 "84b12f28f54c29aa95c2f5c9f07ffb3b2aa39c54740197e20843f136b31fe706"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7925/magpie-cli-darwin-amd64"
      sha256 "c876a7f9a8f63e7fcaab800488ca3aefe7275477aa0a117c73537365301fcaad"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7925/magpie-cli-linux-arm64"
      sha256 "428f3d0df340252e9a542d3aad4aedd6012e004701fd6c2591e6dda696b63664"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7925/magpie-cli-linux-amd64"
      sha256 "0516d84f6a6b0841bfe47cc11a728bb63c959e3c7135fb4ca128fe65ab6c6d63"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
