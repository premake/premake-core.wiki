# Tutorial: Example workspace for an OpenGL application
 This tutorial will show you how to create a simple Premake5 workspace, with a static library project, a windowed app (created with [GLFW](http://www.glfw.org/)) and a unit test project (written with [Catch](https://github.com/philsquared/Catch)).

## Organizing the workspace
 The first thing we need to decide on is how we will structure our folders. We will use this folder structure for our simple example:

```
Hello Premake/
├─ premake5.lua (this file will be used by Premake to build our app)
├─ Build/ (this folder will contain our binaries and objects)
├─ Libraries/ (we will keep GLFW and Catch in here)
├─ Generated/ (we will have Premake put generated files in here, such as makefiles and .sln)
├─ Projects/ (we will keep our projects' sources in subfolders)
│   ├── StaticLibrary/ (this is our static library)
│   ├── App/ (our actual application)
|   └── UnitTests/ (here we will keep unit tests with Catch)
```

 You can structure your projects however you want, and this structure is fairly scalable for bigger projects.

## Getting the required files
 First and foremost, you should follow [this tutorial on how to get premake5](https://github.com/premake/premake-core/wiki/Getting-Premake).
 Secondly, you will need to download GLFW and Catch. You can get precompiled binaries for GLFW or build instructions [here](http://www.glfw.org/download.html). Catch is a header only library, you can get the latest file [here](https://github.com/philsquared/Catch).
 
 For GLFW, we are only interested in the Include/ and Lib/ folders. If you don't see a Lib/ folder, then you will have to build GLFW (follow the link above for instructions). If you see something like lib-vc*/, then you just have to choose the right file for your version of Visual Studio / MinGW (for example, rename lib-vc2015 to lib if you have Visual Studio 2015). Put the **Include/** and **Lib/** folder in **Libraries/GLFW/**.

 For Catch, just save the Catch.hpp file to **Libraries/Catch/Include/Catch.hpp**.

## Other things you can do
 Here are some other suggestions you can add to the example project. You could also consider them "exercises":
* We currently store all our libraries in Libraries/. If we want to use different libraries for different Operating Systems, we should have subfolders in libraries: Libraries/Windows, Libraries/Linux etc.
