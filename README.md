# WindMillGDTAdapter-spm

Private internal RC, not production-approved. Tencent GDT runtime 4.16.10.
Unofficial SPM packaging, not a Tencent official Swift package.
Copyright 2017 Tencent Inc. All Rights Reserved. No additional license granted.
GDTMobSDK and Tquic are separate dynamic binary targets.
Tquic package artifact version identifies the GDT distribution, not a claimed upstream Tquic version.
Device arm64 supported; simulator x86_64 ONLY. No arm64 simulator slice.
Minimum package iOS 13; adapter simulator built for iOS 14.
WebKit intentionally strongly linked for this baseline. Host OTHER_LDFLAGS: $(inherited) -ObjC.
Do not also install duplicate CocoaPods/manual SDK copies.
Local host device unsigned Archive and x86_64 simulator link passed.
Real-device initialization, ads, error callbacks and full privacy acceptance remain pending.
Git is private; OSS binary URLs are unauthenticated. Never overwrite release tags or ZIPs.
