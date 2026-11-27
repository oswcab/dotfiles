function prd-p02 --wraps='export KUBECONFIG=$HOME/.kube/config-prd-p02 && oc project' --description 'alias prd-p02 export KUBECONFIG=$HOME/.kube/config-prd-p02 && oc project'
    export KUBECONFIG=$HOME/.kube/config-prd-p02 && oc project $argv
end
