class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7399/magpie-cli-darwin-arm64"
      sha256 "771d04446c500d56a4168b26c371aeb2f212ec93a9f25b1e3d8e43948c699f22"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7399/magpie-cli-darwin-amd64"
      sha256 "03c44a427df0eeae13e012b4096003057692dcf06445af88b42e87a7ea96654b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7399/magpie-cli-linux-arm64"
      sha256 "aeed653e8a8559b7a50a5d864d94fc95d8b51f71a5803a8614ef2a4b5a3db754"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7399/magpie-cli-linux-amd64"
      sha256 "739e0f94a15d10eff7f758d6ca824fde101096223f52cee26f857faa68380f13"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
