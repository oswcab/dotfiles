function prd-rh02 --wraps='export KUBECONFIG=$HOME/.kube/config-prd-rh02 && oc project' --description 'alias prd-rh02 export KUBECONFIG=$HOME/.kube/config-prd-rh02 && oc project'
    export KUBECONFIG=$HOME/.kube/config-prd-rh02 && oc project $argv
end
