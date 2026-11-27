function prd-m01 --wraps='export KUBECONFIG=$HOME/.kube/config-prd-m01 && oc project' --description 'alias prd-m01=export KUBECONFIG=$HOME/.kube/config-prd-m01 && oc project'
  export KUBECONFIG=$HOME/.kube/config-prd-m01 && oc project $argv
        
end
