# Uncomment the next line to define a global platform for your project
# platform :ios, '9.0'

target 'Tracking' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for Tracking
  pod 'Alamofire', '~> 4.9.1'
  pod 'GoogleMaps', '6.0.1'
  pod 'GooglePlaces', '6.0.0'
  pod 'CRNotifications', :git => 'https://github.com/dkcas11/CRNotifications.git', :branch => 'swift4-2'
  pod 'JGProgressHUD'
  pod 'LanguageManager-iOS'
  pod 'DropDown'


  target 'TrackingTests' do
    inherit! :search_paths
    # Pods for testing
  end

  target 'TrackingUITests' do
    # Pods for testing
  end

end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '11.0'
    end
  end
end
