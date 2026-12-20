class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6854/magpie-cli-darwin-arm64"
      sha256 "fb043cb93084f17c47c98463a0c16dc54f7fdd03a904c77a36b20722a2ebfc35"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6854/magpie-cli-darwin-amd64"
      sha256 "293923df04c858f9e8925c40ef27044b579e58643b127932af316220d5da23e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6854/magpie-cli-linux-arm64"
      sha256 "32d89a10d88b101905451006c5add1a8c799f60974ea840404bbbc91ae47466a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6854/magpie-cli-linux-amd64"
      sha256 "b7d0d9fbac963f406f0c862c501669e85c36493d65a5d6fcbce4fe7dcb942139"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
