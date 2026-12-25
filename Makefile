RAYLIB_DIR ?= C:/libs/raylib-6.2
-include config.mk

CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra -g -I$(RAYLIB_DIR)/include
LDFLAGS = -L$(RAYLIB_DIR)/lib -static
LDLIBS = -lraylib -lopengl32 -lgdi32 -lwinmm

game.exe: $(wildcard game/src/*.cpp) $(wildcard game/src/*.h)
	$(CXX) $(CXXFLAGS) $(filter %.cpp,$^) -o $@ $(LDFLAGS) $(LDLIBS)

.PHONY: clean
clean:
	rm -f game.exe