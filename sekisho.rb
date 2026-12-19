# typed: false
# frozen_string_literal: true

# Written by runetale/sekisho's release workflow. Do not edit.
class Sekisho < Formula
  desc "Privileged access over the Runetale mesh, with credentials Runetale cannot read"
  homepage "https://runetale.com/"
  version "0.1.2"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.1.2/sekisho_0.1.2_darwin_arm64.tar.gz"
      sha256 "01697e09da5df124f1b2dfbbb2d9af3d9183ee060814fe6a24094507dd016c28"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.1.2/sekisho_0.1.2_darwin_amd64.tar.gz"
      sha256 "de4d268618e37c704a540a14a86d1933bddcbda5fa2348e30b5106692aedcb97"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.1.2/sekisho_0.1.2_linux_arm64.tar.gz"
      sha256 "19d225769376e60b5053cae132e07dbffcd5f04dbc11b7c13979f07d19dfee44"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.1.2/sekisho_0.1.2_linux_amd64.tar.gz"
      sha256 "c7026194319dda2d62783f1f761349c9be3815fb594c1b244d5960965575705b"
    end
  end

  def install
    bin.install "sekisho", "sekishod"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sekisho version")
  end
end
