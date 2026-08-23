CXX      = g++
CXXFLAGS = -Wall -Wextra -g

SRCS = main.cpp \
       string.cpp \
       VFSNode.cpp \
       VFS.cpp \
       Submission.cpp \
       Judge.cpp \
       ProblemBank.cpp \
       HttpServer.cpp \
       Server.cpp \
       User.cpp \
       Auth.cpp \
       Problem.cpp \
       TestCase.cpp \
       Leaderboard.cpp \
       Contest.cpp

TARGET = OnlineJudge
OBJS   = $(SRCS:.cpp=.o)
LIBS   = -lpthread

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJS) $(LIBS)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(TARGET)

run: all
	./$(TARGET)