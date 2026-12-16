class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6640/magpie-cli-darwin-arm64"
      sha256 "7bd557206d67f009a71a6d150b40e833d6b66c54dd83b7a05cf790ee150c345e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6640/magpie-cli-darwin-amd64"
      sha256 "f98bf902461864d3a3c8beee6c80099a78089abc431452366825ed6e329c20c7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6640/magpie-cli-linux-arm64"
      sha256 "a9350c2b1a951535091c4c370db10c031baa88fe501d3241eebe738e9cce27e1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6640/magpie-cli-linux-amd64"
      sha256 "3d5464fd5dad0350437585927484305e79d2bdb80c6ba0894dd286c829392311"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
