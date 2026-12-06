cask "lazycoffee" do
  arch arm: "arm64", intel: "x64"

  version "3.4.4"
  sha256 arm:   "90de18e3722e7d41e5877f2448dd55a7ea88e152295878689dad9c57c27975f8",
         intel: "7d0addfabad69ec2582c979c181d67960f226677c2f7b4f8894b2f12ba101971"

  url "https://cdn.lazycoffee.com/releases/v#{version}/LazyCoffee-TOTP-macOS-#{arch}.dmg"
  name "LazyCoffee TOTP"
  desc "Zero-knowledge 2FA authenticator, password vault, and AI Agent credential broker"
  homepage "https://www.lazycoffee.com/en"

  livecheck do
    url "https://www.lazycoffee.com/download/info.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :monterey

  app "LazyCoffee TOTP.app"

  zap trash: [
    "~/Library/Application Support/com.lazycoffee.totp",
    "~/Library/Caches/com.lazycoffee.totp",
    "~/Library/Preferences/com.lazycoffee.totp.plist",
    "~/Library/Saved Application State/com.lazycoffee.totp.savedState",
  ]
end
