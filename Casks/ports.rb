cask "ports" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0"
  sha256 arm:   "e88880b20250d74cf78dad0bef823443932e232c3e6b2ec1a0c4a80cb01e8554",
         intel: "ff02770cd519ef6f54c46b7a01cfd8bec6656a443e587f1644597bf0aced3fa9"

  url "https://github.com/pyjeebz/ports/releases/download/v#{version}/ports_#{version}_darwin_#{arch}.tar.gz"
  name "ports"
  desc "See what's running on your machine, by project — and kill it by name"
  homepage "https://github.com/pyjeebz/ports"

  binary "ports"
end
