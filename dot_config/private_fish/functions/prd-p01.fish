function prd-p01 --wraps='export KUBECONFIG=$HOME/.kube/config-prd-p01 && oc project' --description 'alias prd-p01 export KUBECONFIG=$HOME/.kube/config-prd-p01 && oc project'
    export KUBECONFIG=$HOME/.kube/config-prd-p01 && oc project $argv
end
