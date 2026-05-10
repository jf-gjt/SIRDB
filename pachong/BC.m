function betweennessCentrality = BC(adjacencyMatrix)
    % 获取节点数量
    numNodes = size(adjacencyMatrix, 1);

    % 初始化中介中心度
    betweennessCentrality = zeros(numNodes, 1);

    % 遍历所有节点
    for node = 1:numNodes
        % 初始化距离和路径计数
        distance = inf(numNodes, 1);
        pathCount = zeros(numNodes, 1);
        distance(node) = 0;
        pathCount(node) = 1;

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
                    distance(neighbor) = distance(current) + 1;
                end

                if distance(neighbor) == distance(current) + 1
                    pathCount(neighbor) = pathCount(neighbor) + pathCount(current);
                end
            end
        end

        % 累加中介中心度
        for i = 1:numNodes
            if distance(i) > 0 && distance(i) < inf
                betweennessCentrality(i) = betweennessCentrality(i) + pathCount(i) / pathCount(node);
            end
        end
    end

    % 标准化中介中心度
    normalizationFactor = (numNodes - 1) * (numNodes - 2);
    betweennessCentrality = betweennessCentrality / normalizationFactor;
end
