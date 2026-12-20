# typed: false
# frozen_string_literal: true

# Written by runetale/sekisho's release workflow. Do not edit.
class Sekisho < Formula
  desc "Privileged access over the Runetale mesh, with credentials Runetale cannot read"
  homepage "https://runetale.com/"
  version "0.2.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.2.0/sekisho_0.2.0_darwin_arm64.tar.gz"
      sha256 "7a634f299d55780db721c2755a694e8ed38ae88529356ac79fcc4a94aa5f3e15"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.2.0/sekisho_0.2.0_darwin_amd64.tar.gz"
      sha256 "ae750ee2a5bbdf0a066d5b18871d3ea366415a9d042b0746d99259adc33f138b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.2.0/sekisho_0.2.0_linux_arm64.tar.gz"
      sha256 "ed1632f3c005b4ce670392aa778c49384830a36a8046c4340c930e00523c3072"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.2.0/sekisho_0.2.0_linux_amd64.tar.gz"
      sha256 "9a63c24186e0d1dfef96df03123a5deb4ffff852f051e97bd60fde252646a990"
    end
  end

  def install
    bin.install "sekisho", "sekishod"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sekisho version")
  end
end
