cask "glintshot" do
  version "0.9.0"
  sha256 "019ab08550a3faa908f0bda459ab9b8dfba6f5157fc66a11c7c97dc6dfd44ea3"

  url "https://glintshot.app/downloads/#{version}/Glintshot_#{version}_universal.dmg"
  name "Glintshot"
  desc "Screenshot tool with annotation, OCR and redaction"
  homepage "https://glintshot.app/"

  livecheck do
    url "https://glintshot.app/updates/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Glintshot.app"

  uninstall quit: "com.kubicl.glintshot"

  zap trash: [
    "~/Library/Application Support/com.kubicl.glintshot",
    "~/Library/Caches/com.kubicl.glintshot",
    "~/Library/HTTPStorages/com.kubicl.glintshot",
    "~/Library/Logs/com.kubicl.glintshot",
    "~/Library/Preferences/com.kubicl.glintshot.plist",
    "~/Library/Saved Application State/com.kubicl.glintshot.savedState",
    "~/Library/WebKit/com.kubicl.glintshot",
  ]
end
