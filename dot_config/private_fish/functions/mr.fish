function mr --wraps='glab mr create -a hares -f --fill-commit-body -y' --description 'alias mr=glab mr create -a hares -f --fill-commit-body -y'
  glab mr create -a hares  -f --fill-commit-body -y $argv; 
end
