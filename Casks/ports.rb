cask "ports" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0"
  sha256 arm:   "51710a9d4b3ad44c8110e0b88087bfaf005db4a9d54d5a7cfdc7cf57d8f2c6a6",
         intel: "5fe76371965c1658e97e2951fdf37d3b20d8b739d2e2c4f1c2516231d52a7212"

  url "https://github.com/pyjeebz/ports/releases/download/v#{version}/ports_#{version}_darwin_#{arch}.tar.gz"
  name "ports"
  desc "Every dev server on your machine, by name"
  homepage "https://ports.tools"

  binary "ports"
end
