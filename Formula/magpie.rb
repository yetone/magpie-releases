class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7423/magpie-cli-darwin-arm64"
      sha256 "0a596773f95c013608fdfaf915efdd8a210709b8e1a4337ab2b593937b556134"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7423/magpie-cli-darwin-amd64"
      sha256 "3bc5f9f35af956dc9cf2dd58cd06b321ae906f64116a656c530722e6c589f162"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7423/magpie-cli-linux-arm64"
      sha256 "7f4cb4df3c61c7373f0a174306d88c6c52b46e368fc5afe78c129a86e9b6194d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7423/magpie-cli-linux-amd64"
      sha256 "925e4e5f254e372f95dcd73dd61ed7653d74053d5c2449bb9f405594a938772e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
