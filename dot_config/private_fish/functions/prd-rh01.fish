function prd-rh01 --wraps='export KUBECONFIG=$HOME/.kube/config-prd-rh01 && oc project' --description 'alias prd-rh01 export KUBECONFIG=$HOME/.kube/config-prd-rh01 && oc project'
    export KUBECONFIG=$HOME/.kube/config-prd-rh01 && oc project $argv
end
