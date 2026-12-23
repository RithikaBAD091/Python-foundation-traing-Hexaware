graph={
    "Python Basics":["Advance Python"], #python basics is connected to advance python
    "Advance Python": ["Machine Learning"],
    "SQL Basics":["Data Analytics"],
    "Machine Learning":[],
    "Data Analytics":[""]
}


def dfs(graphh, node, visited = None):
    if visited is None:
        visited = set()
    
    if node in visited:
        return

    visited.add(node)
    print(node)

    for neighbor in graphh.get(node, []):
        dfs(graphh, neighbor, visited)

dfs(graph, "Python Basics")