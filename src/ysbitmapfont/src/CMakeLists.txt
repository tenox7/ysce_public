set(TARGET_NAME "ysbitmapfont")

if(NOT "${YS_OPENGL_VERSION}" STREQUAL "OpenGLES2")
	set(platform_SRCS ysglusefontbitmap.c)
	# Textured-quad bitmap blit for the SDL2 backend on GLES-backed desktop GL (gl4es).
	# Only the SDL2 window backend uses it.
	if(YSFLIGHT_USE_SDL)
		list(APPEND platform_SRCS ysglbmpblit.c)
	endif()
else()
	set(platform_SRCS "")
endif()

add_library(${TARGET_NAME}
	${platform_SRCS}
	ysglfontdata.c
	ysglfontbitmaputil.c
	ysglmaketextbitmap.c
	ysglsldrawfontbitmap.c
	ysglfontdata.h
	ysglbmpblit.h
)
target_link_libraries(${TARGET_NAME} ysgl)
target_include_directories(${TARGET_NAME} PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
