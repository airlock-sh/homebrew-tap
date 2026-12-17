# Template for airlock-sh/homebrew-tap (REL-INST-001). The release workflow fills in the
# version and checksums and opens a PR against the tap. It installs the signed, notarized
# release binary, never a source build.
class Airlock < Formula
  desc "Sandbox for local AI coding agents: containment, credential injection, audit"
  homepage "https://github.com/airlock-sh/airlock"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/airlock-sh/airlock/releases/download/v0.1.1/airlock-universal2-apple-darwin.tar.gz"
    sha256 "fc8eff87e8f39c08c23204537e5cc9d5f7b6e756aa714581cfef2e0f585b3138"
  end

  on_linux do
    on_intel do
      url "https://github.com/airlock-sh/airlock/releases/download/v0.1.1/airlock-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eb010a869dbbb40d094a121143faa5444f91538250273a9dde52356839f07081"
    end
    on_arm do
      url "https://github.com/airlock-sh/airlock/releases/download/v0.1.1/airlock-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6b723910f31a5cb80a129cd3e3fc5108016ed709048c5183e0eaa33201e59fae"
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
