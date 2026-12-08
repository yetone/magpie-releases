class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5950/magpie-cli-darwin-arm64"
      sha256 "03fcf0fc146cfc09965739388a2134ba3889e591a9b2f66aba1e9272e5762d77"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5950/magpie-cli-darwin-amd64"
      sha256 "a9f033497c7461e375db168939c72c8cc49d75801141d7ee4e153264536f9fb7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5950/magpie-cli-linux-arm64"
      sha256 "efdb44a5403a2a655479ec1b1beca6c9652d505257c1d299f9715938ee7e9878"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5950/magpie-cli-linux-amd64"
      sha256 "b8de6a85aeeda8df26b846d5cb20236ef71556cfb7855d949e3b9f74b5ee6948"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
