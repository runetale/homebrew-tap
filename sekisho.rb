# typed: false
# frozen_string_literal: true

# Written by runetale/sekisho's release workflow. Do not edit.
class Sekisho < Formula
  desc "Privileged access over the Runetale mesh, with credentials Runetale cannot read"
  homepage "https://runetale.com/"
  version "0.1.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.1.1/sekisho_0.1.1_darwin_arm64.tar.gz"
      sha256 "b5b8def14401d34341e9067bee91a8d3c91ef31fc07934a1e33bf3078621dd4b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.1.1/sekisho_0.1.1_darwin_amd64.tar.gz"
      sha256 "e34c73699591dd262c019e0806a826ae6e93a86dc85d7d909927be8a15fb4b56"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.1.1/sekisho_0.1.1_linux_arm64.tar.gz"
      sha256 "d4b8f8fdbf277e3a07121a1c32d3b2d2f56cbb152da4d53170ac227cccd91826"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.1.1/sekisho_0.1.1_linux_amd64.tar.gz"
      sha256 "e60a2a5d5586fcdc621f6c870133e4ceef20f8538e595087ddca83538e7e97a3"
    end
  end

  def install
    bin.install "sekisho", "sekishod"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sekisho version")
  end
end
