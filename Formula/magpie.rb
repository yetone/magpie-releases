class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8017/magpie-cli-darwin-arm64"
      sha256 "29b565b6cd17b1efc3ea627b14deff63f510df31537db8afb401c386f3cf8f18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8017/magpie-cli-darwin-amd64"
      sha256 "f51d5d537ebbf6bae54dea567ded1fe2108c87db813956fd7dd7863c5106cfd5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8017/magpie-cli-linux-arm64"
      sha256 "1f54b97469923fe6d9739da9fb1e179b66ab0cd6b93424650d4b570fac2ce254"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8017/magpie-cli-linux-amd64"
      sha256 "23cf51f194de02bb02f1f949d8a2e681591075566c697a53dfd75e4b497d16d7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
