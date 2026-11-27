function prd-host --wraps='export KUBECONFIG=$HOME/.kube/config-prd-host && oc project' --description 'alias prd-host=export KUBECONFIG=$HOME/.kube/config-prd-host && oc project'
  export KUBECONFIG=$HOME/.kube/config-prd-host && oc project $argv
        
end
