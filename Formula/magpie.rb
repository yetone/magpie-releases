class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6494/magpie-cli-darwin-arm64"
      sha256 "94f08caec357c8d8e7fb04f35406cbb6d888d9ce6d77ea5a6770d3061b1fe5e9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6494/magpie-cli-darwin-amd64"
      sha256 "dffba6bf712040e533fa37e7c93294321556d739251e73b78a73541330253ee4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6494/magpie-cli-linux-arm64"
      sha256 "2501df3db38dea9d21548cd52ecbbeaee5931ea0a5bd36992ba401a6ec8dacaa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6494/magpie-cli-linux-amd64"
      sha256 "7ad7f9e5a1ee9cb08d3fb0b0c8889c55c834b08a7792a8569ebeef329b6396bf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
