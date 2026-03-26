require 'jar-dependencies'

version = '3.4.1'
natives = 'natives-macos-arm64'
require_jar 'org.lwjgl', 'lwjgl', version
require_jar 'org.lwjgl', 'lwjgl-sdl', version
require_jar 'org.lwjgl', 'lwjgl', natives, version
require_jar 'org.lwjgl', 'lwjgl-sdl', natives, version

java_import org.lwjgl.sdl.SDLMessageBox

SDLMessageBox::SDL_ShowSimpleMessageBox(
  SDLMessageBox::SDL_MESSAGEBOX_INFORMATION,
  "Hello, world",
  "Hello from LWJGL's SDL bindings!",
  0)
