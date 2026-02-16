% Define the function
f = @(x) x*(5*pi - x);

% Set interval and epsilon
a = 20;
b = 30;
epsilon = 1;

% Golden section search for maximization
tol = 1e-5; % Tolerance for convergence
r = (1 - sqrt(5)) / 2;

x1 = b - r * (b - a);
x2 = a + r * (b - a);

while abs(b - a) > tol
  if f(x1) < f(x2) % Find minimum of negative of function (maximize original)
    a = x1;
  else
    b = x2;
  end
  x1 = b - r * (b - a);
  x2 = a + r * (b - a);
end

% Approximate maximum within epsilon
x_max = (a + b) / 2;
f_max = f(x_max);

% Check if another point within epsilon exists
x_left = x_max - epsilon;
x_right = x_max + epsilon;

if x_left >= a && f(x_left) >= f_max - epsilon
  disp('Another maximum point within epsilon to the left exists.');
elseif x_right <= b && f(x_right) >= f_max - epsilon
  disp('Another maximum point within epsilon to the right exists.');
end

% Display results
fprintf('Maximum value within epsilon (%.1f) on [%.1f, %.1f]: %.4f at X = %.4f\n', ...
  epsilon, a, b, f_max, x_max);