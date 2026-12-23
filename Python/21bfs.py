from collections import deque

graph={
    "Python Basics":["Advance Python"], #python basics is connected to advance python
    "Advance Python": ["Machine Learning"],
    "SQL Basics":["Data Analytics"],
    "Machine Learning":[],
    "Data Analytics":[""]
}

def bfs(graph, start):
    visited = {start}
    queue = deque([start])
    while queue:
        node = queue.popleft()
        print(node)
        for neighbor in graph.get(node, []):
            if neighbor not in visited:
                visited.add(neighbor)
                queue.append(neighbor)

bfs(graph, "Python Basics")

