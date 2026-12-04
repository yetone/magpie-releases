class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5595/magpie-cli-darwin-arm64"
      sha256 "01757cf957466c56521a15c012a29f6c9940cd73f50a0276dd55ce5baace388f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5595/magpie-cli-darwin-amd64"
      sha256 "166ead39434ada7476d5c5d3fb41dc164f5a93b9b66fccf2990173503a9baf1e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5595/magpie-cli-linux-arm64"
      sha256 "29c83d29eb9ba42dd994f532fc36f1613e01619acecd765a8e29d88c9756e4f5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5595/magpie-cli-linux-amd64"
      sha256 "b1c7bdd868a7b0d950fdbf95d070fb34eff811d0c036b29345670ef72bea1d79"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
