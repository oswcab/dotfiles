function rhel-p01 --wraps='export KUBECONFIG=$HOME/.kube/config-rhel-p01 && oc project' --description 'alias rhel-p01 export KUBECONFIG=$HOME/.kube/config-rhel-p01 && oc project'
    export KUBECONFIG=$HOME/.kube/config-rhel-p01 && oc project $argv
end
