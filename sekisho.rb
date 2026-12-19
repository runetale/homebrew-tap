# typed: false
# frozen_string_literal: true

# Written by runetale/sekisho's release workflow. Do not edit.
class Sekisho < Formula
  desc "Privileged access over the Runetale mesh, with credentials Runetale cannot read"
  homepage "https://runetale.com/"
  version "0.1.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.1.0/sekisho_0.1.0_darwin_arm64.tar.gz"
      sha256 "33288b3f898e064b4b85db132884820a61c4e4830fb4330de841a85d471b0418"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.1.0/sekisho_0.1.0_darwin_amd64.tar.gz"
      sha256 "2eb422f39e86cbb5b0968568ba976f96a85eb0b6ffa3069092dc15aa693e6d67"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.1.0/sekisho_0.1.0_linux_arm64.tar.gz"
      sha256 "dceed5f91b47e043beaae6e41a567f8950208e8fba8e07ed5cdf26b7516b5eb7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.1.0/sekisho_0.1.0_linux_amd64.tar.gz"
      sha256 "0858b86ee1cb64ff443c06abb5f8679c0010e91fbd5c4cc1cbe135abb1c8c967"
    end
  end

  def install
    bin.install "sekisho", "sekishod"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sekisho version")
  end
end
