function degreeCentrality = DC(adjacencyMatrix)
    % 获取节点数量
    numNodes = size(adjacencyMatrix, 1);

    % 初始化度中心度
    degreeCentrality = zeros(numNodes, 1);

    % 计算无向图的度中心度
    if isequal(adjacencyMatrix, adjacencyMatrix')
        for node = 1:numNodes
            degreeCentrality(node) = sum(adjacencyMatrix(node, :));
        end
    else
        % 计算有向图的度中心度
        inDegrees = sum(adjacencyMatrix, 1);
        outDegrees = sum(adjacencyMatrix, 2);
        degreeCentrality = inDegrees' + outDegrees;
    end
end
