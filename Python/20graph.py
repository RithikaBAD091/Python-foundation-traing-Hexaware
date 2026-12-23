#Adjacency list

graph={
    "Python Basics":["Advance Python"], #python basics is connected to advance python
    "Advance Python": ["Machine Learning"],
    "SQL Basics":["Data Analytics"],
    "Machine Learning":[],
    "Data Analytics":[""]
}

#adjacency matrix

graph_matrix = [[0,1,0],
                [0,0,1],
                [0,0,0]
]

print(graph["SQL Basics"])

graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "SQL Basics": ["Data Analytics"],
    "Machine Learning": [],
    "Data Analytics": []
}

print(graph)

print(graph["Python Basics"])

print(graph.keys())

courses = list(graph.keys())

matrix = []

for course in courses:
    row = []

    for connected_course in courses:
        if connected_course in graph[course]:
            row.append(1)
        else:
            row.append(0)

    matrix.append(row)

for row in matrix:
    print(row)

