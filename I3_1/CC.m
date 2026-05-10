function closenessCentrality = CC(adjacencyMatrix)
    % 获取节点数量
    numNodes = size(adjacencyMatrix, 1);

    % 初始化接近中心度
    closenessCentrality = zeros(numNodes, 1);

    % 遍历所有节点
    for node = 1:numNodes
        % 初始化距离
        distance = inf(numNodes, 1);
        distance(node) = 0;

        % 初始化队列
        queue = [];
        queue = [queue, node];

        % BFS遍历
        while ~isempty(queue)
            current = queue(1);
            queue = queue(2:end);

            neighbors = find(adjacencyMatrix(current, :) > 0);
            for i = 1:length(neighbors)
                neighbor = neighbors(i);

                if distance(neighbor) == inf
                    queue = [queue, neighbor];
                    distance(neighbor) = distance(current) + adjacencyMatrix(current, neighbor);
                end
            end
        end

        % 计算节点的接近中心度
        closenessCentrality(node) = 1 / sum(distance);
        closenessCentrality(node) = exp(closenessCentrality(node) -1);
    end
end
