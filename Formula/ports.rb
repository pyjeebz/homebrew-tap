# typed: false
# frozen_string_literal: true

class Ports < Formula
  desc "See what's running on your machine, by project — and kill it by name"
  homepage "https://github.com/pyjeebz/ports"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/pyjeebz/ports/releases/download/v0.1.0/ports_0.1.0_darwin_amd64.tar.gz"
      sha256 "ff02770cd519ef6f54c46b7a01cfd8bec6656a443e587f1644597bf0aced3fa9"
    end
    if Hardware::CPU.arm?
      url "https://github.com/pyjeebz/ports/releases/download/v0.1.0/ports_0.1.0_darwin_arm64.tar.gz"
      sha256 "e88880b20250d74cf78dad0bef823443932e232c3e6b2ec1a0c4a80cb01e8554"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/pyjeebz/ports/releases/download/v0.1.0/ports_0.1.0_linux_amd64.tar.gz"
      sha256 "3bf73731e8aaa57bb23c0310340a97e547c28c29828f070faa3d6009edfa4c47"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/pyjeebz/ports/releases/download/v0.1.0/ports_0.1.0_linux_arm64.tar.gz"
      sha256 "efb9137f9542c3502c91e667ed93686d2f84518e34971704379d4a3bb536a0c4"
    end
  end

  def install
    bin.install "ports"
  end

  test do
    system "#{bin}/ports", "--version"
  end
end
