# Template for airlock-sh/homebrew-tap (REL-INST-001). The release workflow fills in the
# version and checksums and opens a PR against the tap. It installs the signed, notarized
# release binary, never a source build.
class Airlock < Formula
  desc "Sandbox for local AI coding agents: containment, credential injection, audit"
  homepage "https://github.com/airlock-sh/airlock"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/airlock-sh/airlock/releases/download/v0.1.0/airlock-universal2-apple-darwin.tar.gz"
    sha256 "456ed6add45ea4406d7259d9e556ce766675154bee30b409f506395d925223a0"
  end

  on_linux do
    on_intel do
      url "https://github.com/airlock-sh/airlock/releases/download/v0.1.0/airlock-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8ef541543a31698afe46654c9c6da240aa5a0cfd54e9413389c8b579e4ed9e40"
    end
    on_arm do
      url "https://github.com/airlock-sh/airlock/releases/download/v0.1.0/airlock-aarch64-unknown-linux-musl.tar.gz"
      sha256 "667e75dc0538afa402b357d26fd2c5cad184d24300d9d69f5b6d803091c3928a"
    end
  end

  def install
    bin.install "airlock"
    doc.install "LICENSE", "NOTICE", "THIRD_PARTY_LICENSES.html"
  end

  test do
    assert_match "airlock #{version}", shell_output("#{bin}/airlock version")
  end
end
