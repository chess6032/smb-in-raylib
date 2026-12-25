CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra -g -IC:/libs/raylib-6.2/include
LDFLAGS = -LC:/libs/raylib-6.2/lib -static
LDLIBS = -lraylib -lopengl32 -lgdi32 -lwinmm

game.exe: $(wildcard game/src/*.cpp) $(wildcard game/src/*.h)
	$(CXX) $(CXXFLAGS) $(filter %.cpp,$^) -o $@ $(LDFLAGS) $(LDLIBS)

.PHONY: clean
clean:
	rm -f game.exe