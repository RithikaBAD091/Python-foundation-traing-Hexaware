"""
from collections import deque
def find_path(graph, start, target):

    graph={
    "Python Basics":["Advance Python"], #python basics is connected to advance python
    "Advance Python": ["Machine Learning"],
    "SQL Basics":["Data Analytics"],
    "Machine Learning":[],
    "Data Analytics":[""]
}

    queue = deque([start, [start]])
    visited = {start}
    while queue:
        node, path = queue.popleft()
        if node == target:
            return path
        for neighbor in graph.get(node, []):
            if neighbor not in visited:
                visited.add(neighbor)
                queue.append((neighbor, path + [neighbor]))
        return None

print(find_path(graph, "Python Basics", "Machine Learning"))
"""

graph = {
    "Python": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "SQL": ["Data Analytics"],
    "Machine Learning": ["Deep Learning"],
    "Data Analytics": ["AI"],
    "Deep Learning": [],
    "AI": []
}

from collections import deque

def bfs(graph, start):
    visited = set()
    queue = deque([start])

    while queue:
        course = queue.popleft()

        if course not in visited:
            print(course)
            visited.add(course)

            for next_course in graph[course]:
                queue.append(next_course)

bfs(graph, "Python")


def dfs(graph, course, visited):
    if course not in visited:
        print(course)
        visited.add(course)

        for next_course in graph[course]:
            dfs(graph, next_course, visited)

dfs(graph, "Python", set())

def has_cycle(graph):
    visited = set()
    path = set()

    def check(course):
        if course in path:
            return True

        if course in visited:
            return False

        visited.add(course)
        path.add(course)

        for next_course in graph[course]:
            if check(next_course):
                return True

        path.remove(course)
        return False

    for course in graph:
        if check(course):
            return True

    return False


if has_cycle(graph):
    print("Cycle exists")
else:
    print("No cycle exists")

