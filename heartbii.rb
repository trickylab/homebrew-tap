class Heartbii < Formula
  desc "Keeps your Mac awake while AI coding agents work"
  homepage "https://github.com/trickylab/heartbii"
  version "0.1.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/trickylab/heartbii/releases/download/v0.1.0/heartbii-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "f984291a1b0cbbfc86e3171f8d3af15ca18fa17d89a8ee143ad61aecc6a95699"
    end
    on_intel do
      url "https://github.com/trickylab/heartbii/releases/download/v0.1.0/heartbii-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "f2ebe4cded8022e83cc9b5e9718822b8b2cfd49c32c5bab7027f24f08fa0ccbb"
    end
  end

  # A formula, not a cask: the app is not notarized, and macOS blocks such an app when a cask installs it.
  def install
    prefix.install "heartbii.app"
    # Through opt, so that the path stays the same after an upgrade.
    bin.write_exec_script opt_prefix/"heartbii.app/Contents/MacOS/heartbii"
  end

  service do
    run opt_prefix/"heartbii.app/Contents/MacOS/heartbii"
    process_type :interactive
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heartbii --version")
  end
end
