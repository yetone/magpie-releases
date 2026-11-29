class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5084/magpie-cli-darwin-arm64"
      sha256 "422ecec80983a300a7626841cf37d4eff3b7ec8298c7e2daabca6abb79b02070"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5084/magpie-cli-darwin-amd64"
      sha256 "b621dd88339517dc665b2583284e469773791a95de8eba369f027f92289188e2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5084/magpie-cli-linux-arm64"
      sha256 "cca947a4b73698f556c132040b8d3db4b6c7ce0c61480145734f838a14a18373"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5084/magpie-cli-linux-amd64"
      sha256 "0c43ae596a09f7a1662e1a38f397060a6e75cde2a60b753c7e9f57f4ea65833b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
