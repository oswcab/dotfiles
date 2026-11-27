function prd-es01 --wraps='export KUBECONFIG=$HOME/.kube/config-prd-es01 && oc project' --description 'alias prd-es01 export KUBECONFIG=$HOME/.kube/config-prd-es01 && oc project'
    export KUBECONFIG=$HOME/.kube/config-prd-es01 && oc project $argv
end
