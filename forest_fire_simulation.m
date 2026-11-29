
clear;clc;

% Create a forest with 50 rows and 50 columns
rows = 50;
cols = 50;

% 0 = Healthy tree
% 1 = Burning tree
% 2 = Burnt tree

forest = zeros(rows, cols);
% Set the starting fire position
fireRow = 25;
fireCol = 25;

% Set the centre tree on fire
forest(fireRow, fireCol) = 1;

% Display the forest
figure(1);

imagesc(forest);

colormap([0 0.6 0;
    1 0 0;
    0.3 0.3 0.3]);

clim([-0.5 2.5]);

axis equal tight;

title('Forest Fire Simulation');
xlabel('Forest Columns');
ylabel('Forest Rows');

colorbar;



%% Simulate fire spreading

maxSteps = 50;
% Store the number of trees in each state
healthyCount = zeros(maxSteps + 1, 1);
burningCount = zeros(maxSteps + 1, 1);
burntCount = zeros(maxSteps + 1, 1);

% Record the initial number of trees
healthyCount(1) = nnz(forest == 0);
burningCount(1) = nnz(forest == 1);
burntCount(1) = nnz(forest == 2);

for step = 1:maxSteps

    % Create a copy of the forest
    nextForest = forest;

    % Check every cell
    for r = 1:rows
        for c = 1:cols

            % Burning tree becomes burnt
            if forest(r,c) == 1

                nextForest(r,c) = 2;

                % Check healthy trees
            elseif forest(r,c) == 0

                % Check the 8 neighbours
                for dr = -1:1
                    for dc = -1:1

                        % Skip the current cell
                        if dr == 0 && dc == 0
                            continue;
                        end

                        neighbourRow = r + dr;
                        neighbourCol = c + dc;

                        % Check neighbour is inside the forest
                        if neighbourRow >= 1 && neighbourRow <= rows && ...
                                neighbourCol >= 1 && neighbourCol <= cols

                            % If a neighbour is burning
                            if forest(neighbourRow, neighbourCol) == 1

                                % Healthy tree catches fire
                                nextForest(r,c) = 1;

                            end

                        end
                    end
                end

            end
        end
    end

    % Update the forest
    forest = nextForest;
    % Record the number of trees
    healthyCount(step + 1) = nnz(forest == 0);
    burningCount(step + 1) = nnz(forest == 1);
    burntCount(step + 1) = nnz(forest == 2);

    % Display the current forest
    imagesc(forest);

    colormap([0 0.6 0;
        1 0 0;
        0.3 0.3 0.3]);

    clim([-0.5 2.5]);

    axis equal tight;

    title(['Forest Fire Simulation - Step ', num2str(step)]);
    xlabel('Forest Columns');
    ylabel('Forest Rows');

    drawnow;
    pause(0.2);

    % Stop when there are no burning trees
    if ~any(forest(:) == 1)
        break;
    end

end


%% Plot the results

% Keep only the time steps that were completed
timeSteps = 0:step;

healthyCount = healthyCount(1:step+1);
burningCount = burningCount(1:step+1);
burntCount = burntCount(1:step+1);

% Create the graph
figure(2);
clf;

plot(timeSteps, healthyCount, 'g', 'LineWidth', 2);
hold on;

plot(timeSteps, burningCount, 'r', 'LineWidth', 2);

plot(timeSteps, burntCount, 'k', 'LineWidth', 2);

xlabel('Time Step');
ylabel('Number of Trees');

title('Forest Fire Simulation Results');

legend('Healthy Trees', 'Burning Trees', 'Burnt Trees');

grid on;
hold off;


%% Display final results

fprintf('Forest Fire Simulation Completed!\n');

fprintf('Healthy trees remaining: %d\n', nnz(forest == 0));

fprintf('Burning trees remaining: %d\n', nnz(forest == 1));

fprintf('Burnt trees: %d\n', nnz(forest == 2));
