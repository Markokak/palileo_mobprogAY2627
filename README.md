# Mark Aeron R. Palileo
# 2024-1002703
# INF 241

Laboratory 0: Discussion - 
Setting up my Flutter development environment involved several challenges, particularly configuring the Android SDK, Command-line Tools, and launching the Android Emulator. One issue I encountered was an inconsistent SDK package location warning because I had two Command-line Tools folders with different versions (22.0 and 23.0). I also experienced emulator problems, such as black screens, automatic shutdowns, and ADB showing the device as offline or unresponsive.

To troubleshoot these issues, I used commands such as flutter doctor -v, adb devices -l, emulator -list-avds, and sdkmanager --list_installed. I also checked Windows Event Viewer and experimented with different emulator launch settings to identify possible causes.

Through this experience, I learned that Flutter depends on properly configured development tools, including the Android SDK, JDK, and emulator. In future projects, I will verify system requirements, keep SDK installations organized, check dependencies using flutter doctor, and test emulators early to avoid configuration problems.


Laboratory 1: Discussion -
I encountered an issue with the file name, but it was intentionally modified by our instructor as part of the activity, so we had to identify and fix it ourselves. I also did not have much difficulty adding pictures for the enhancements. However, I struggled with the widget in Enhancement 3 because the updates I made were not appearing, and the output remained the same despite making several changes. To resolve this, I added another file containing reusable code, which helped me implement the necessary changes. After that, I was finally able to apply and complete the enhancement successfully.


Laboratory 2: Discussion - 
During the enhancement, I had trouble getting the bottom navigation bar to appear, even after making several changes to the code. I went back through the layout and navigation setup, found what needed adjusting, and got it working. I also had an issue with images in my posts. The post showed "Image preview" instead of the picture because I had forgotten to provide the imageUrl. Once I added it, the image displayed correctly.


Laboratory 3: Discussion - 
I integrated the widgets by importing and reusing `PostCard`, `CustomInformation`, and `CustomButton` in the Profile screen, and connected `ProfileScreen` to the Home screen’s bottom navigation. One challenge was renaming files and classes, which caused errors when references still used the old names. I fixed them by updating the affected imports and references.

Laboratory 4: Discussion - 
Tapping a notification (CustomInformation) opens the DetailScreen with that post's details and shows the user's profile picture, or a person icon if there is none. A PostCard opens the same DetailScreen when tapped, but its Like button also works directly in the feed, with the count staying the same between the feed and the DetailScreen. One challenge was that the detail page first showed the notification's activity text, like "shared a post", instead of the actual post, so I fixed it to show the real post content.