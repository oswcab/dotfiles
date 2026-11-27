function prd-rh03 --wraps='export KUBECONFIG=$HOME/.kube/config-prd-rh03 && oc project' --description 'alias prd-rh03 export KUBECONFIG=$HOME/.kube/config-prd-rh03 && oc project'
    export KUBECONFIG=$HOME/.kube/config-prd-rh03 && oc project $argv
end
