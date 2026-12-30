class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8068/magpie-cli-darwin-arm64"
      sha256 "b1bd5463a293f79c7543c92ef99a1394de87f1b7d09e4fe454d08fe6e559e393"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8068/magpie-cli-darwin-amd64"
      sha256 "b4e21f69f1fccd9b403fb825d3752beddf638d93f7626ab1068d54c18a956bc0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8068/magpie-cli-linux-arm64"
      sha256 "6361e878ec8179677151b25014e6b1bf4f6b6c9c1ec3bf8d0eea30e67f61ced2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8068/magpie-cli-linux-amd64"
      sha256 "6c40e0fef210773747493f50c42e90fa10c0754030f811fb627113a338cdd688"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
