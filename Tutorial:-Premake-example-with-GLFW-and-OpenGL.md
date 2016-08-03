# Tutorial: Premake example with GLFW and OpenGL
This tutorial will show you how to create a simple Premake5 workspace, with a **static library project**, a **windowed app** (created with [GLFW](http://www.glfw.org/)) and a **unit test project** (written with [Catch](https://github.com/philsquared/Catch)).

## Organizing the workspace
The first thing we need to decide on is how we will structure our folders. We will use this folder structure for our simple example:

```
Hello Premake/
├─ premake5.lua (this file will be used by Premake to build our app)
├─ Build/ (this folder will contain our binaries and objects)
├─ Libraries/ (we will store GLFW and Catch in here)
├─ Generated/ (Premake will put generated files in here, such as makefiles and .sln)
├─ Projects/ (we will keep our projects' sources in subfolders)
│   ├── ExampleLib/ (this is our static library)
│   ├── App/ (our actual application)
|   └── UnitTests/ (here we will keep unit tests with Catch)
```

 You can structure your projects however you want, and this structure is fairly scalable for bigger projects.

## Getting the required files
First and foremost, you should follow [this tutorial on how to get premake5](https://github.com/premake/premake-core/wiki/Getting-Premake).

 Secondly, you will need to download GLFW and Catch. 
* You can get precompiled binaries for GLFW or build instructions [here](http://www.glfw.org/download.html). 
    
    For GLFW, we are only interested in the Include/ and Lib/ folders. This tutorial was written for 64 bit systems, so you should get the 64 bit binaries, but you can also get the 32 bit ones if you are on a 32 bit system. Remember to change the **architecture** setting a bit further in this tutorial.
     * For Linux: If you don't see a Lib/ folder, then you will have to build GLFW (follow the link above for instructions). 
     * For Windows: If you see something like lib-vc\*/, then you just have to choose the right file for your version of Visual Studio / MinGW (for example, rename lib-vc2015 to lib if you have Visual Studio 2015). 

    Put the **Include/** and **Lib/** folder in **Libraries/GLFW/**.

* Catch is a header only library, you can get the latest file [here](https://github.com/philsquared/Catch).
    
    For Catch, just save the Catch.hpp file to **Libraries/Catch/Include/Catch.hpp**.


## Adding some code
 You can add code to your projects before or after setting up your Premake files. We will add code beforehand so we can get an idea of what we want premake to do. **This isn't a GLFW / OpenGL tutorial, so you can just copy and paste the C++ files if you're only interested in Premake**.

### The library code
 The library is just a simple wrapper around GLFWwindow. It hides the implementation of the window, so our other projects needn't know how the window is implemented.

These files should be in Projects/ExampleLib/

**ExampleLib.hpp**
```c++
#ifndef EXAMPLE_LIB_HPP
#define EXAMPLE_LIB_HPP 1

#include <string>
#include <memory>

// Forward declare GLFWwindow to avoid including glfw3.h
struct GLFWwindow;

namespace ExLib
{	
	class Window
	{
	public:
		Window(int width, int  height, const std::string& title);
		~Window();

		bool shouldClose() const noexcept;

		void pollEvents() const noexcept;

		void swapBuffers() const noexcept;

		std::pair<int, int> getWindowSize() const noexcept;
		
	private:
		GLFWwindow* wnd;
	};
}

#endif
```

**ExampleLib.cpp**
```c++
#include "ExampleLib.hpp"

#include <GLFW/glfw3.h>

namespace ExLib
{
	Window::Window(int width, int height, const std::string& title)
	{
		glfwInit();
		wnd = glfwCreateWindow(width, height, title.c_str(), nullptr, nullptr);
		glfwMakeContextCurrent(wnd);
	}
	
	Window::~Window()
	{
		glfwDestroyWindow(wnd);
		glfwTerminate();
	}

	bool Window::shouldClose() const noexcept
	{
		return glfwWindowShouldClose(wnd) != 0;
	}

	void Window::pollEvents() const noexcept
	{
		glfwPollEvents();
	}

	void Window::swapBuffers() const noexcept
	{
		glfwSwapBuffers(wnd);
	}

	std::pair<int, int> Window::getWindowSize() const noexcept
	{
		std::pair<int, int> sz{};
		glfwGetWindowSize(wnd, &sz.first, &sz.second);
		return sz;
	}
}
```

### The application
The application includes the lib to be able to open a window and just draws a white triangle using fixed-pipeline functions. **Again, this isn't an OpenGL tutorial, if you want to learn OpenGL, you should use the modern graphics pipeline.**
```c++
#include <ExampleLib.hpp>

#if defined _WIN32
	#include <Windows.h>
#endif

#include <gl/GL.h>

int main()
{
	using namespace ExLib;
	Window window{ 800, 600, "Hello World!" };

	while (!window.shouldClose())
	{
		window.pollEvents();
		
		// Please note: this is old, OpenGL 1.1 code. It's here for simplicity.
		glBegin(GL_TRIANGLES);
			glVertex2f(-0.5f, -0.5f);
			glVertex2f(0.5f, -0.5f);
			glVertex2f(0, 0.5f);
		glEnd();

		window.swapBuffers();
	}

	return 0;
}
```

### The tests
This test just checks if the created window has the same size as the requested size.

```c++
#define CATCH_CONFIG_MAIN
#define CATCH_CPP11_OR_GREATER
#include <Catch.hpp>

#include <ExampleLib.hpp>

TEST_CASE("Window tests", "[ExampleLib]")
{
	using namespace ExLib;
	Window w{ 600, 400, "Test Window" };

	auto size = w.getWindowSize();

	REQUIRE(size.first == 600);
	REQUIRE(size.second == 400);
}
```

## The premake5.lua file
 Premake will look for a premake5.lua file in the folder when you call it. If you want to (re)generate the project files, then you have to call `premake5 <action>`, where action is something like vs2015 or gmake.

### Workspace settings
We first set some global settings that all our projects will use. We do this after our call to the workspace() function.

```lua
-- The name of your workspace will be used, for example, to name the Visual Studio .sln file generated by Premake.
workspace "Hello Premake"
	-- We set the location of the files Premake will generate
	location "Generated"
	
	-- Configurations are often used to store some compiler / linker settings together.
    -- The Debug configuration will be used by us while debugging.
    -- The optimized Release configuration will be used when shipping the app.
	configurations { "Debug", "Release" }
	
	-- We will compile for x86_64. You can change this to x86 for 32 bit builds.
	architecture "x86_64"
	
	filter { "configurations:Debug" }
		-- We want debug symbols in our debug config
		flags { "Symbols" }
	
	filter { "configurations:Release" }
		-- Release should be optimized
		optimize "On"
	
	-- We indicate that all the projects are C++ only
	language "C++"
```

### Some functions
 We declare some functions before we start declaring the projects. It's a good idea to use functions to
avoid repeating yourself. It's also easier to change some settings in a function than to change them in every single file.
```lua
-- We will use this function in our projects to have a centralized Build/ folder.
-- All paths are relative to *this* file.
function setOutputDirectory()
	-- This is a variable visible only in this function
	local projName = "%{prj.name}"
	
	-- Note: we used the token {cfg.configuration}, which will be replaced
	-- by Debug or Release depending on the configuration
	targetdir ("Build/Bin/" .. projName .. "/{cfg.configuration}")
	objdir ("Build/Obj/" .. projName .. "/{cfg.configuration}")
end
	
-- This function is used by projects to include and link against GLFW
function useGLFW()
	includedirs "Libraries/GLFW/Include"
	libdirs "Libraries/GLFW/Lib"
	links "glfw3"
end
```

## The static library
```lua
-- Our first project, the static library
project "ExampleLib"
	-- kind is used to indicate the type of this project.
	kind "StaticLib"
	
	-- We specify where are the source files.
	-- It would be better to separate header files in a folder and sources
	-- in another, but for our simple project we will put everything in the same place.
	-- Note: ** means recurse in subdirectories, so it will get all the files in ExampleLib/
	files "Projects/ExampleLib/**"
	
	-- We need GLFW, so we include and link against it
	useGLFW()
	
	setOutputDirectory()
```
### The application
```lua
-- The windowed app
project "App"
	kind "WindowedApp"
	files "Projects/App/**"
	
	-- We add a dependency. This means ExampleLib will be built before App.
	dependson "ExampleLib"
	-- We also need the headers
	includedirs "Projects/ExampleLib"
	
	-- We link against a library that's in the same workspace, so we can just
	-- use the project name - premake is really smart and will handle everything for us.
	
	links "ExampleLib"
	
	-- We also link against glfw3 because we have a static library.
	useGLFW()
	
	-- Now we need to add the OpenGL system libraries
	
	filter { "system:windows" }
		links { "OpenGL32" }
		
	filter { "system:not windows" }
		links { "GL" }
		
	-- We disable filters to be able to set the project's global configuration
	filter { }
		
	setOutputDirectory()
```
### The tests
```lua
project "UnitTests"
	-- Catch displays information in the console
	kind "ConsoleApp"
	
	files "Projects/UnitTests/**"

	dependson "ExampleLib"
	links { "ExampleLib", "glfw3" }
	
	includedirs { "Libraries/Catch/Include", "Projects/ExampleLib/" }
	
	useGLFW()
	
	setOutputDirectory()
```

## Other things you can do
 Here are some other suggestions you can add to the example project. You could also consider them "exercises":
* We currently store all our libraries in Libraries/. If we want to use different libraries for different Operating Systems, we should have subfolders in libraries: Libraries/Windows, Libraries/Linux etc.
* Separate the source files into Include/ and Source/, so that all headers are in Include and all .cpp files are in Source/.
* Add a [custom post build command](https://github.com/premake/premake-core/wiki/postbuildcommands) to automatically run tests after building ExampleLib.
