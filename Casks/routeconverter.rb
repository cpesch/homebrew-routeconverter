cask "routeconverter" do
  arch arm: "aarch64", intel: "x64"

  version "3.9"
  sha256 arm:   "6de0186a4b9239f98f7bbb7314d4bb49b559bffaf32acbf5d3a4d02b3f61018f",
         intel: "859311b6bc3d9b3208a9380053f1d64dbc57d8a62440e31b2725e52ebdce4029"

  url "https://releases.routeconverter.com/previous-releases/#{version}/RouteConverterMac-#{arch}.app.zip"
  name "RouteConverter"
  desc "Convert, edit and visualize GPS routes, tracks and waypoints"
  homepage "https://www.routeconverter.com/"

  livecheck do
    url "https://github.com/cpesch/RouteConverter/releases/latest"
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: :big_sur

  app "RouteConverter.app"

  caveats do
    <<~EOS
      RouteConverter.app is not notarized by Apple, so Gatekeeper blocks the
      first launch. Open the app once, then go to System Settings > Privacy &
      Security and choose Open Anyway, or run:
        xattr -dr com.apple.quarantine "#{appdir}/RouteConverter.app"
    EOS
  end
end
