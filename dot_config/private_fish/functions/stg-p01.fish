function stg-p01 --wraps='export KUBECONFIG=$HOME/.kube/config-stg-p01 && oc project' --description 'alias stg-p01 export KUBECONFIG=$HOME/.kube/config-stg-p01 && oc project'
    export KUBECONFIG=$HOME/.kube/config-stg-p01 && oc project $argv
end
