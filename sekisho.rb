# typed: false
# frozen_string_literal: true

# Written by runetale/sekisho's release workflow. Do not edit.
class Sekisho < Formula
  desc "Privileged access over the Runetale mesh, with credentials Runetale cannot read"
  homepage "https://runetale.com/"
  version "0.2.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.2.1/sekisho_0.2.1_darwin_arm64.tar.gz"
      sha256 "6d6590278469226f2b73f8e89f51c2366ba5e0eaab90715d72a86f385224daca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.2.1/sekisho_0.2.1_darwin_amd64.tar.gz"
      sha256 "4d849625cae606cc9d719cdcabcc7946113b86afc3b141f3e07b0ab02dc0ee27"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.2.1/sekisho_0.2.1_linux_arm64.tar.gz"
      sha256 "3ce20b8b172a40e6955cc2f7e1384118d761fb432d7bce00109a2f36bde0547b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.2.1/sekisho_0.2.1_linux_amd64.tar.gz"
      sha256 "825e7d0b550f24b0c7932d221abcb38b504d7f409252f6397edb17b2b5dc0485"
    end
  end

  def install
    bin.install "sekisho", "sekishod"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sekisho version")
  end
end
