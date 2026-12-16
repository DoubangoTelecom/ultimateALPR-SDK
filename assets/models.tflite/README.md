All files in this folder are symlinks from [models](../models). They're the minimal set of models for the SDK work on ARM devices. It's a subset to reduce your final apk size on Android or any other device.

On Windows, you should checkout the code like this: `git clone -c core.symlinks=true https://github.com/DoubangoTelecom/ultimateALPR-SDK.git`

On Windows, you may get errors (e.g. `java.lang.AssertionError: Operation failed: [File reader]Not a Doubango deep-learning model`) if the symlinks are not correctly checked out. Check issue #308 (https://github.com/DoubangoTelecom/ultimateALPR-SDK/issues/308) for more info.

Read https://www.doubango.org/SDKs/anpr/docs/Frequently_Asked_Questions_%28FAQ%29.html#how-to-reduce-my-application-size to understand why we use symlinks.
