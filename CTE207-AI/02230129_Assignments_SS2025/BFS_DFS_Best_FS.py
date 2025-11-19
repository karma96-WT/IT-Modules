from queue import Queue, PriorityQueue

# BFS
def bfs(graph, start):
    visited = set()
    q = Queue()
    q.put(start)
    visited.add(start)

    print("BFS Traversal:")
    while not q.empty():
        node = q.get()
        print(node, end=' ')
        for neighbor in graph[node]:
            if neighbor not in visited:
                q.put(neighbor)
                visited.add(neighbor)
    print()

# DFS
def dfs(graph, start, visited=None):
    if visited is None:
        visited = set()
        print("DFS Traversal:")
    visited.add(start)
    print(start, end=' ')
    for neighbor in graph[start]:
        if neighbor not in visited:
            dfs(graph, neighbor, visited)

# Best First Search (Greedy using heuristic)
def best_first_search(graph, start, goal, heuristic):
    visited = set()
    pq = PriorityQueue()
    pq.put((heuristic[start], start))

    print("\nBest-First Search Traversal:")
    while not pq.empty():
        _, node = pq.get()
        if node in visited:
            continue
        print(node, end=' ')
        visited.add(node)
        if node == goal:
            print("\nGoal reached!")
            return
        for neighbor in graph[node]:
            if neighbor not in visited:
                pq.put((heuristic[neighbor], neighbor))
    print("\nGoal not reachable.")

# Main function to accept user input and run all searches
def main():
    num_nodes = int(input("Enter number of nodes: "))
    graph = {str(i): [] for i in range(num_nodes)}

    print("Enter edges (from to): Type 'done' when finished.")
    while True:
        edge = input("Edge: ")
        if edge.lower() == 'done':
            break
        u, v = edge.split()
        graph[u].append(v)
        graph[v].append(u)  # Assuming undirected graph

    print("\nGraph representation (adjacency list):")
    for node in graph:
        print(f"{node}: {graph[node]}")

    start_node = input("\nEnter start node for traversal: ")

    bfs(graph, start_node)
    dfs(graph, start_node)
    print()

    # Best First Search requires heuristics and goal
    goal_node = input("Enter goal node for Best-First Search: ")
    heuristic = {}
    print(f"Enter heuristic values for each node (0 for goal node):")
    for node in graph:
        heuristic[node] = int(input(f"Heuristic for node {node}: "))
    
    best_first_search(graph, start_node, goal_node, heuristic)

if __name__ == "__main__":
    main()
