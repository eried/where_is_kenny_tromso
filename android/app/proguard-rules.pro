# Release (R8) keep rules.
#
# google_mobile_ads 9.x (GMA SDK 25.x) pulls in androidx.work, which uses a Room
# database whose generated *_Impl class is instantiated by reflection. With AGP 9
# R8 stripped it, and the release app crashed at launch with:
#   "Failed to create an instance of androidx.work.impl.WorkDatabase"
-keep class * extends androidx.room.RoomDatabase { <init>(); }
-keep class androidx.work.impl.WorkDatabase_Impl { *; }
-keep class androidx.work.impl.** extends androidx.room.RoomDatabase { *; }
