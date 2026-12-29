class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7972/magpie-cli-darwin-arm64"
      sha256 "037f7c503b9cb03c72df3805d70c0e48fea4f332a3439a16d563b2cc132eb67f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7972/magpie-cli-darwin-amd64"
      sha256 "ee4f5cb8effd9f53c0bc9643efc69c39081f4bbd2b2621614c10a3711b3e4f32"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7972/magpie-cli-linux-arm64"
      sha256 "55c3f88f67b6aba68d759b3a520b70b55c59adce54796640064195085c8f192b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7972/magpie-cli-linux-amd64"
      sha256 "84e66b7658535e5754a1d4479d2968d323b5a9d6b8c104889eb324ce973ba553"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
