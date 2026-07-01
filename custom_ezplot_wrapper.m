function custom_ezplot_wrapper(f, x_range)
% CUSTOM_EZPLOT_WRAPPER Plots a function using ezplot based on input function and range.
%
% Inputs:
%   f        - Function handle (e.g., @(x) sin(x) or @(x) x.^2)
%   x_range  - A vector containing the bounds [xmin, xmax]

    % 1. Validation: Check if the input is a function handle
    if ~isa(f, 'function_handle')
        error('The first input must be a function handle (e.g., @(x) sin(x)).');
    end

    % 2. Validation: Check if x_range has exactly two elements
    if length(x_range) ~= 2
        error('The second input must be a vector containing [xmin, xmax].');
    end

    % 3. Plotting using ezplot
    % ezplot automatically handles the sampling and creates a smooth curve.
    % We pass the function handle 'f' and the range 'x_range'.
    fprintf('Plotting the function...\n');
    ezplot(f, x_range);

    % 4. Enhancing the plot aesthetics
    grid on; % Enable grid for better visibility
    xlabel('x-axis');
    ylabel('f(x)');
    title('Graph of the provided function');
    
    fprintf('Plotting completed successfully.\n');
end

%% --- HOW TO USE THIS FUNCTION (Example Script) ---
% Copy the lines below into your Command Window or a separate script to test:
%
% my_func = @(x) sin(x) ./ x; % Example: Sinc function
% my_range = [-10, 10];       % Example range
% custom_ezplot_wrapper(my_func, my_range);
